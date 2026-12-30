# Tests an ESP-r installer from start to end, with no questions: installs it, runs the ESP-r test
# suite (tester\ci_tests.sh) on the installed copy as ordinary users, the security checks, opens
# the window, installs again over it, uninstalls it and looks for anything left behind.
# It installs, removes and makes accounts: only for a throwaway machine (a CI runner, or
# Windows Sandbox, see sandbox.ps1), hence the switch -Throwaway.
#   powershell -ExecutionPolicy Bypass -File windows-cygwin\test_installer.ps1 -Setup ESP-r_X11-13.3.19-setup.exe -Throwaway
# Exit code 0: all passed. Logs: folder -Log (summary.txt, failures.txt, one folder per test group).
param(
  [Parameter(Mandatory = $true)][string]$Setup,
  [string]$Parts = 'suite,security,upgrade,uninstall',
  [string]$Groups = 'validation,exemplars,prj-menus,documentation,ashrae140,tm33',   # of ci_tests.sh
  [string]$Log = "$PWD\windows_test_logs",
  [int]$Parallel = 0,                                     # test groups at the same time; 0: what the memory allows
  [int]$Minutes = 120,                                    # limit for the test suite
  [switch]$Throwaway
)
$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
if (-not $Throwaway) { 'This changes the machine: add -Throwaway if it is a CI runner or a sandbox.'; exit 2 }
New-Item -ItemType Directory -Force $Log | Out-Null; $Log = (Resolve-Path $Log).Path
. "$PSScriptRoot\test_common.ps1"
'' | Set-Content "$Log\failures.txt"; Remove-Item "$Log\summary.txt" -ErrorAction SilentlyContinue
$Setup = (Resolve-Path $Setup).Path; $todo = $Parts -split ','; $app = "$env:ProgramFiles\ESP-r_X11"; $cyg = "$app\cygwin"
$menu = "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\ESP-r for Windows (X11 edition)"
$key = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\ESP-r_X11_is1'
$silent = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
function Invoke-Setup($options, $name) { (Start-Process -Wait -PassThru $Setup "$silent /LOG=`"$Log\$name.log`" $options").ExitCode }

foreach ($p in $todo) { if ($p -notin 'suite','security','upgrade','uninstall') { throw "Unknown part: $p" } }
# ---- Install
if (Test-Path $app) { throw "$app already exists" }
$env:PATH = "$env:SystemRoot\System32;$env:SystemRoot;$env:SystemRoot\System32\WindowsPowerShell\v1.0"  # no Cygwin of the machine
New-Item -ItemType Directory "$app" | Out-Null; Set-Content "$app\version.dll" x      # a folder made by somebody else
Check ((Invoke-Setup '' 'setup_refused1') -ne 0 -and -not (Test-Path $cyg)) 'install: refuses a folder that already has files'
Remove-Item -Recurse -Force $app
Check ((Invoke-Setup '/DIR=C:\ESP-r' 'setup_refused2') -ne 0 -and -not (Test-Path C:\ESP-r)) 'install: refuses a folder outside Program Files'
$t = Get-Date; $x = Invoke-Setup '' 'setup'
Check ($x -eq 0 -and (Test-Path "$cyg\opt\esp-r\bin\prj.exe")) "install: silent, exit $x, $([int]((Get-Date) - $t).TotalSeconds) s"
if ($x -ne 0) { exit 1 }
$i = Get-ItemProperty $key; $names = (Get-ChildItem $menu | Sort-Object Name | ForEach-Object BaseName) -join ', '
Check ($names -eq 'ESP-r for Windows (X11 edition), Terminal (Cygwin), Uninstall ESP-r for Windows (X11 edition)') "Start menu: $names"
Check (-not (Get-ChildItem "$env:PUBLIC\Desktop", "$env:USERPROFILE\Desktop" -Filter 'ESP-r*' -ErrorAction SilentlyContinue)) 'no desktop icon'
Check ($i.Publisher -eq 'ESRU' -and (Test-Path $i.DisplayIcon) -and $i.DisplayName -eq 'ESP-r for Windows (X11 edition)' -and $i.UninstallString -match '/SILENT') "Installed apps: $($i.DisplayName) $($i.DisplayVersion), $($i.Publisher), $([int]($i.EstimatedSize / 1024)) MB, with icon"
if ((Get-AuthenticodeSignature $Setup).Status -eq "Valid") {
  $f = @(Get-Item "$app\*.exe") + @(Get-ChildItem "$cyg\opt" -Recurse -Filter *.exe)
  $u = @($f | Where-Object { (Get-AuthenticodeSignature $_.FullName).Status -ne "Valid" })
  Check ($u.Count -eq 0) "signed: the installer, the uninstaller and the programs of ESP-r ($($f.Count) files) $($u.Name -join " ")"
  $f = @(Get-ChildItem "$cyg\bin" -File | Where-Object Extension -in ".exe", ".dll")
  "     Cygwin files signed: $(@($f | Where-Object { (Get-AuthenticodeSignature $_.FullName).Status -eq "Valid" }).Count) of $($f.Count)"
} else { "     the installer is not signed" }

# ---- ESP-r test suite, one ordinary account per group
if ($todo -contains 'suite') {
  $Shared = "$env:ProgramData\esp-r-test"; New-Item -ItemType Directory -Force $Shared | Out-Null
  Copy-Item -Recurse -Force (Join-Path (Split-Path $PSScriptRoot) 'tester') "$Shared\tester"
  # Windows reserves all the memory of a program when it starts (bps 1.3 GB, prj 0.9 GB, twice while it
  # starts another one): count 4 GB per group with one simulation at a time, and 1.5 GB per simulation more.
  $gb = (Get-CimInstance Win32_OperatingSystem).FreeVirtualMemory / 1MB; $cpu = [int]$env:NUMBER_OF_PROCESSORS
  if (-not $Parallel) { $Parallel = [Math]::Max(1, [Math]::Min([Math]::Min($cpu, ($Groups -split ',').Count), [Math]::Floor($gb / 4))) }
  $sims = [int][Math]::Max(1, [Math]::Min([Math]::Floor($cpu / $Parallel), 1 + [Math]::Floor(($gb / $Parallel - 4) / 1.5)))
  "suite: $Parallel groups at a time, $sims simulations each ($([int]$gb) GB can be reserved)"
  # short folders: ESP-r does not take paths over 72 characters. OMP_NUM_THREADS: the answer of nproc
  [IO.File]::WriteAllText("$Shared\group.sh", "export OMP_NUM_THREADS=$sims`nS=/cygdrive/c/ProgramData/esp-r-test`n" +
    '$S/tester/ci_tests.sh $1 /opt/esp-r /tmp/l; x=$?; cp -r /tmp/l $S/$1/logs; exit $x' + "`n")
  $wait = [Collections.Queue]@($Groups -split ','); $on = @(); $done = @(); $k = 0; $end = (Get-Date).AddMinutes($Minutes)
  while ($wait.Count -or $on.Count) {
    while ($wait.Count -and $on.Count -lt $Parallel) {
      $g = $wait.Dequeue(); $k++; $c = New-TestUser "esprsuite$k"
      $j = Start-As $c $g "`"$cyg\bin\bash.exe`" /etc/esp-r/start.sh bash /cygdrive/c/ProgramData/esp-r-test/group.sh $g"
      $j | Add-Member Started (Get-Date); $on += $j
    }
    Start-Sleep 2; $still = @()
    foreach ($j in $on) { if ((Test-Path "$($j.Dir)\exit.txt") -or $j.Process.HasExited -or (Get-Date) -gt $end) { $done += $j
        $x = "$(Get-Content "$($j.Dir)\exit.txt" -ErrorAction SilentlyContinue)".Trim()
        if (-not $x) { $x = 'none (stopped or out of time)' }
        Copy-Item -Recurse -Force "$($j.Dir)\logs" "$Log\$($j.Tag)" -ErrorAction SilentlyContinue
        Copy-Item "$($j.Dir)\out.txt" "$Log\$($j.Tag).txt" -ErrorAction SilentlyContinue
        Get-Content "$Log\$($j.Tag)\failures.txt" -ErrorAction SilentlyContinue | Add-Content "$Log\failures.txt"
        Check ($x -eq '0') "suite $($j.Tag): exit $x, $([int]((Get-Date) - $j.Started).TotalMinutes) min"
        Get-Content "$Log\$($j.Tag)\summary.txt" -ErrorAction SilentlyContinue | ForEach-Object { "     $_" }
      } else { $still += $j } }
    $on = $still
  }
  for ($n = 1; $n -le $k; $n++) { Remove-TestUser "esprsuite$n" }
  Remove-Item -Recurse -Force $Shared -ErrorAction SilentlyContinue
}

# ---- Security, with two users and the window of ESP-r
if ($todo -contains 'security') {
  & powershell -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\test_security.ps1" -TwoUsers -Log $Log
  $script:Failed += $LASTEXITCODE
}

# ---- Install again while ESP-r is open, then uninstall while it is open
if ($todo -contains 'upgrade') {
  Start-Process "$app\ESP-r.exe"; Start-Sleep 8
  $x = Invoke-Setup '' 'setup_again'
  Check ($x -eq 0 -and (Test-Path "$cyg\opt\esp-r\bin\prj.exe") -and -not (Get-Process prj, XWin -ErrorAction SilentlyContinue)) "install again while ESP-r is open: exit $x"
}
if ($todo -contains 'uninstall') {
  Start-Process "$app\ESP-r.exe"; Start-Sleep 8; $model = "$env:USERPROFILE\ESP-r"
  Set-Content "$model\keep.txt" 'model of the user'
  $s = (Get-ItemProperty $key).UninstallString; $q = $s.IndexOf('"', 1)
  Start-Process -Wait $s.Substring(1, $q - 1) ($s.Substring($q + 1).Trim() + ' /SUPPRESSMSGBOXES')
  for ($n = 0; $n -lt 60 -and (Test-Path $app); $n++) { Start-Sleep 1 }
  Check (-not (Test-Path $app)) "uninstall while ESP-r is open: the folder is gone $(Get-ChildItem $app -Recurse -Force -ErrorAction SilentlyContinue | Select-Object -First 3 -Expand FullName)"
  Check (-not (Test-Path $menu) -and -not (Test-Path $key)) 'uninstall: Start menu and list of apps are clean'
  $reg = Get-ItemProperty 'HKLM:\SOFTWARE\Cygwin\Installations', 'HKCU:\SOFTWARE\Cygwin\Installations' -ErrorAction SilentlyContinue | Out-String
  Check ($reg -notmatch 'ESP-r') 'uninstall: nothing of its Cygwin in the registry'
  Check (Test-Path "$model\keep.txt") 'uninstall: the models of the user are still there'
}
"==== $script:Failed failed; logs in $Log"
if ($script:Failed) { exit 1 }
