# Builds the ESP-r installer for Windows from this source tree, with no questions.
# Needs only Windows 10/11 or Server 2019+ (64 bit), an administrator and the internet:
# it installs Cygwin (in its own folder) and Inno Setup. Best on a throwaway machine:
# a CI runner, or Windows Sandbox (sandbox.ps1).
#   powershell -ExecutionPolicy Bypass -File windows-cygwin\build_installer.ps1
# Result: <Out>\ESP-r_X11-<version>-setup.exe and its .sha256. After a failure, repeat one
# step only with -Steps, e.g. -Steps bundle,installer
param(
  [string[]]$Steps = @('cygwin','build','bundle','sign','installer'),
  [string]$Cygwin = 'C:\cygwin64',            # build tools, not what is delivered
  [string]$Cache  = 'C:\cygwin-packages',     # downloaded Cygwin packages
  [string]$Bundle = 'C:\esp-r-win',           # what goes into the installer
  [string]$Out    = '',                       # default: folder "output" of the source tree
  [string]$SignCommand = $env:ESPR_SIGN_COMMAND,   # signs a file, as in Inno Setup: signtool sign /a /fd sha256 /tr <time server> /td sha256 $f
  [switch]$SignCygwin,                        # sign the files of Cygwin too, not only those made here
  [int]$Jobs      = [int]$env:NUMBER_OF_PROCESSORS
)
$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = 'Tls12'
$Steps = $Steps -split ','                    # -File passes a list as one text
$src = Split-Path $PSScriptRoot
if (-not $Out) { $Out = Join-Path $src 'output' }
$work = Join-Path $env:TEMP 'esp-r-build'
New-Item -ItemType Directory -Force $work, $Out | Out-Null
if ($src -match '\s') { throw "The path of the source has a space: $src" }
if ([IO.File]::ReadAllText("$PSScriptRoot\make_bundle.sh").Contains("`r")) { throw 'Windows line ends: clone again with git -c core.autocrlf=false clone ...' }

function Get-Checked($url, $file, $sha256) {  # download; stop if it is not the expected file
  for ($i = 1; ; $i++) { try { Invoke-WebRequest -UseBasicParsing $url -OutFile $file; break } catch { if ($i -ge 5) { throw }; Start-Sleep (10 * $i) } }
  $h = (Get-FileHash $file -Algorithm SHA256).Hash
  if ($h -ne $sha256) { Remove-Item $file; throw "$url is not the expected file (SHA256 $h)" }
}
function Invoke-Cygwin($command) {
  & "$Cygwin\bin\bash.exe" -lc $command
  if ($LASTEXITCODE -ne 0) { throw "Failed ($LASTEXITCODE): $command" }
}
function Get-CygPath($p) { '/cygdrive/' + $p.Substring(0,1).ToLower() + $p.Substring(2).Replace('\','/') }
$u = Get-CygPath $src

foreach ($step in $Steps) {
  "==== $step  $(Get-Date -Format s)"
  switch ($step) {
    'cygwin' {
      # cygwin.com refuses downloads from CircleCI: the setup program comes from the Chocolatey
      # package. It checks the signature of the package list, and the packages against the list.
      if (-not (Test-Path "$work\cygwin-setup\tools\setup-x86_64.exe")) {
        Get-Checked 'https://community.chocolatey.org/api/v2/package/cygwin/3.6.12' "$work\cygwin.zip" '908898f81af312bca78cc9802f0678c0bbca72c04ab62a26fd154a537c021dfd'
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        [IO.Compression.ZipFile]::ExtractToDirectory("$work\cygwin.zip", "$work\cygwin-setup")
      }
      $pk = 'gcc-core,gcc-g++,gcc-fortran,make,libX11-devel,libXft-devel,libxml2-devel,libxslt-devel,libsqlite3-devel,xorg-server,xinit,xkbcomp,xterm,mintty,tcsh,ImageMagick,dejavu-fonts,xorg-x11-fonts-misc,fontconfig,gzip,tar,findutils,diffutils,cygutils-extra'
      $p = Start-Process -Wait -PassThru "$work\cygwin-setup\tools\setup-x86_64.exe" -ArgumentList "-q -n -N -d -R $Cygwin -l $Cache -s https://mirrors.kernel.org/sourceware/cygwin -P $pk"
      if ($p.ExitCode -ne 0) { throw "Cygwin setup: exit $($p.ExitCode)" }
      Invoke-Cygwin 'gcc --version | head -1; command -v gfortran make magick XWin mintty cygcheck'
    }
    'build' {
      # In parallel first. A file can be compiled before the module it needs, and Install stops
      # there: call it again, it goes on from that point (about one stop per module). The last pass is a normal one: it
      # compiles what is left and decides whether the build is good.
      if ($Jobs -gt 1) {
        for ($i = 1; $i -le 40; $i++) {
          $q = if ($i -gt 1) { '--quick_rebuild' }
          & "$Cygwin\bin\bash.exe" -lc "cd '$u' && MAKEFLAGS='-j$Jobs -k' ./Install --silent $q -d /opt/esp-r > build_parallel.log 2>&1"
          "parallel pass $i`: exit $LASTEXITCODE  $(Get-Date -Format s)"
          if ($LASTEXITCODE -eq 0) { break }
        }
        Invoke-Cygwin "cd '$u' && ./Install --silent --quick_rebuild -d /opt/esp-r > build.log 2>&1 || { tail -40 build.log; exit 1; }"
      } else {
        Invoke-Cygwin "cd '$u' && ./Install --silent -d /opt/esp-r > build.log 2>&1 || { tail -40 build.log; exit 1; }"
      }
      Invoke-Cygwin 'ls /opt/esp-r/bin/*.exe | wc -l; test -x /opt/esp-r/bin/prj.exe -a -x /opt/esp-r/bin/bps.exe -a -x /opt/esp-r/bin/res.exe'
    }
    'bundle' {
      Invoke-Cygwin "cd '$u' && windows-cygwin/make_bundle.sh /opt/esp-r $(Get-CygPath $Bundle) $(Get-CygPath $Cache)"
      # The launcher, with the C# compiler that is part of Windows (.NET Framework 4)
      $csc = "$env:SystemRoot\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
      & $csc /nologo /target:winexe /platform:x64 /optimize+ "/win32icon:$Bundle\esp-r.ico" "/out:$Bundle\ESP-r.exe" "$PSScriptRoot\launcher.cs"
      if ($LASTEXITCODE -ne 0) { throw 'The launcher did not compile' }
    }
    'sign' {
      if (-not $SignCommand) { 'not signed: there is no -SignCommand'; break }
      if ($SignCommand.Contains('"') -or -not $SignCommand.Contains('$f')) { throw '-SignCommand: $f is the file, and $q a quote (") if you need one' }
      $files = @(Get-Item "$Bundle\ESP-r.exe") + @(Get-ChildItem "$Bundle\cygwin\opt" -Recurse -File | Where-Object Extension -in '.exe', '.dll')
      if ($SignCygwin) { $files += Get-ChildItem "$Bundle\cygwin\bin", "$Bundle\cygwin\lib" -Recurse -File | Where-Object Extension -in '.exe', '.dll', '.so' }
      $n = 0
      foreach ($f in $files) {
        if ((Get-AuthenticodeSignature $f.FullName).Status -eq 'Valid') { continue }
        $c = $SignCommand.Replace('$f', "`"$($f.FullName)`"").Replace('$q', '"')
        $p = Start-Process -Wait -PassThru -NoNewWindow cmd.exe "/s /c `"$c`""
        $s = (Get-AuthenticodeSignature $f.FullName).Status
        if ($p.ExitCode -ne 0 -or $s -ne 'Valid') { throw "Not signed: $($f.FullName) (exit $($p.ExitCode), signature $s)" }
        $n++
      }
      "$n files signed, $($files.Count - $n) were signed already"
    }
    'installer' {
      $iscc = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"
      if (-not (Test-Path $iscc)) {
        Get-Checked 'https://github.com/jrsoftware/issrc/releases/download/is-6_7_3/innosetup-6.7.3.exe' "$work\innosetup.exe" '9c73c3bae7ed48d44112a0f48e66742c00090bdb5bef71d9d3c056c66e97b732'
        Start-Process -Wait "$work\innosetup.exe" '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /ALLUSERS'
      }
      $v = ((Get-Content "$src\Version" -TotalCount 1) -split ' ')[1].TrimStart('V')
      $mb = { param($d) [int]((Get-ChildItem $d -Recurse -Force -File | Measure-Object Length -Sum).Sum / 1MB) }
      $esp = & $mb "$Bundle\cygwin\opt"; $all = & $mb $Bundle
      $sign = @(if ($SignCommand) { "/Sespr=$SignCommand", "/DSign" })           # the installer and the uninstaller
      & $iscc /Qp @sign "/DBundle=$Bundle" "/DAppVersion=$v" "/DEspMB=$esp" "/DCygwinMB=$($all - $esp)" "/O$work\output" "$PSScriptRoot\esp-r.iss"
      if ($LASTEXITCODE -ne 0) { throw 'Inno Setup failed' }
      # made in a local folder: an antivirus of another computer that shares $Out can disturb Inno Setup
      if ($SignCommand -and (Get-AuthenticodeSignature "$work\output\ESP-r_X11-$v-setup.exe").Status -ne "Valid") { throw "The installer is not signed" }
      $exe = "$Out\ESP-r_X11-$v-setup.exe"; Move-Item -Force "$work\output\ESP-r_X11-$v-setup.exe" $exe
      "$((Get-FileHash $exe -Algorithm SHA256).Hash.ToLower())  $(Split-Path -Leaf $exe)" | Set-Content -Encoding ascii "$exe.sha256"
      "installer $([int]((Get-Item $exe).Length/1MB)) MB; installed: ESP-r $esp MB + Cygwin $($all - $esp) MB = $all MB"
      Get-Content "$exe.sha256"
    }
    default { throw "Unknown step: $step" }
  }
}
"==== done  $(Get-Date -Format s)"
