# Builds the ESP-r installer for Windows from this source tree, with no questions.
# Needs only Windows 10/11 or Server 2019+ (64 bit), an administrator and the internet:
# it installs Cygwin (in its own folder) and Inno Setup. Best on a throwaway machine:
# a CI runner, or Windows Sandbox (sandbox.ps1).
#   powershell -ExecutionPolicy Bypass -File windows-cygwin\build_installer.ps1
# Result: <Out>\ESP-r_X11-<version>-setup.exe and its .sha256. After a failure, repeat one
# step only with -Steps, e.g. -Steps bundle,installer
# The step msix, only when asked for, makes <Out>\ESP-r_X11-<version>.msix for the Microsoft Store.
param(
  [string[]]$Steps = @('cygwin','build','bundle','sign','installer'),
  [string]$Cygwin = 'C:\cygwin64',            # build tools, not what is delivered
  [string]$Cache  = 'C:\cygwin-packages',     # downloaded Cygwin packages
  [string]$Bundle = 'C:\esp-r-win',           # what goes into the installer
  [string]$Out    = '',                       # default: folder "output" of the source tree
  [string]$SignCommand = $env:ESPR_SIGN_COMMAND,   # signs a file, as in Inno Setup: signtool sign /a /fd sha256 /tr <time server> /td sha256 $f
  [switch]$SignCygwin,                        # sign the files of Cygwin too, not only those made here
  # step msix: the identity that the Microsoft Store gave to ESP-r (Partner Center, Product identity); not secret
  [string]$MsixName = 'ESRU-EnergySystemsResearc.ESP-rforWindowsX11Editio',
  [string]$MsixPublisher = 'CN=762E0AD5-23AA-4D6B-A92E-21810F4BEAD7', [string]$MsixPublisherName = 'ESRU - Energy Systems Research Unit',
  [string]$MsixVersion = '',                  # default: numbers of the file Version and .0; each one sent to the Store must be higher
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
  $h = (Get-FileHash $file -Algorithm $(if ($sha256.Length -eq 128) { 'SHA512' } else { 'SHA256' })).Hash
  if ($h -ne $sha256) { Remove-Item $file; throw "$url is not the expected file ($h)" }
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
    'msix' {
      # makeappx comes from the package of build tools of Microsoft; nothing is installed
      $kit = "$work\sdk-buildtools"
      if (-not (Test-Path $kit)) {
        Get-Checked 'https://api.nuget.org/v3-flatcontainer/microsoft.windows.sdk.buildtools/10.0.28000.3231/microsoft.windows.sdk.buildtools.10.0.28000.3231.nupkg' "$work\sdk.zip" '7e327450dc134a1f8d2f16e69b011a4e353f70df856314745da9d6a866795f5203bf40773335e2214fc41533f26f7ceaec62c7b86b875760b3007043120d3d37'
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        [IO.Compression.ZipFile]::ExtractToDirectory("$work\sdk.zip", $kit)
      }
      $makeappx = (Get-ChildItem $kit -Recurse -Filter makeappx.exe | Where-Object { $_.Directory.Name -eq 'x64' } | Select-Object -First 1).FullName
      $v = ((Get-Content "$src\Version" -TotalCount 1) -split ' ')[1].TrimStart('V')
      if (-not $MsixVersion) { $MsixVersion = (($v -split '-')[0] -replace '[^0-9.]') + '.0' }
      if ($MsixVersion -notmatch '^[1-9]\d*\.\d+\.\d+\.0$') { throw "Version $MsixVersion`: the Store wants four numbers, the last one 0" }
      $m = "$work\msix"; Remove-Item -Recurse -Force $m -ErrorAction SilentlyContinue; New-Item -ItemType Directory "$m\Assets" | Out-Null
      $x = [IO.File]::ReadAllText("$PSScriptRoot\AppxManifest.xml")
      foreach ($k in @(('NAME', $MsixName), ('PUBLISHER', $MsixPublisher), ('PUBLISHERNAME', $MsixPublisherName), ('VERSION', $MsixVersion))) {
        $x = $x.Replace("@$($k[0])@", [Security.SecurityElement]::Escape($k[1])) }
      [IO.File]::WriteAllText("$m\AppxManifest.xml", $x)
      Add-Type -AssemblyName System.Drawing
      $icon = [Drawing.Image]::FromFile("$src\src\bitmaps\hicolor\192x192\apps\esp-r.png")
      foreach ($a in @(('StoreLogo', 50), ('Square44x44Logo', 44), ('Square150x150Logo', 150))) {
        $b = New-Object Drawing.Bitmap $a[1], $a[1]; $g = [Drawing.Graphics]::FromImage($b); $g.InterpolationMode = 'HighQualityBicubic'
        $g.DrawImage($icon, 0, 0, $a[1], $a[1]); $g.Dispose(); $b.Save("$m\Assets\$($a[0]).png", [Drawing.Imaging.ImageFormat]::Png); $b.Dispose() }
      $icon.Dispose()
      # The list of files: the same bundle as the installer, which stays as it is
      $list = @('[Files]')
      foreach ($d in $Bundle, $m) { $d = (Resolve-Path $d).Path.TrimEnd('\')
        $list += Get-ChildItem $d -Recurse -Force -File | ForEach-Object { "`"$($_.FullName)`" `"$($_.FullName.Substring($d.Length + 1))`"" } }
      [IO.File]::WriteAllLines("$work\msix.txt", [string[]]$list)
      $f = "$Out\ESP-r_X11-$v.msix"
      & $makeappx pack /o /h SHA256 /f "$work\msix.txt" /p $f > "$work\msix.log"
      if ($LASTEXITCODE -ne 0) { Get-Content "$work\msix.log" -Tail 20; throw 'makeappx failed' }
      "msix $([int]((Get-Item $f).Length/1MB)) MB, $MsixName $MsixVersion, $MsixPublisher; not signed: the Store signs it"
    }
    default { throw "Unknown step: $step" }
  }
}
"==== done  $(Get-Date -Format s)"
