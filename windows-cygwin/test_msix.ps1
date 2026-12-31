# Tests the package for the Microsoft Store (build_installer.ps1 -Steps msix), with no questions:
# signs a copy with a certificate made here, installs it, opens and closes ESP-r, then as ordinary
# users starts all the modules and runs the ESP-r test suite, and uninstalls it.
# It makes accounts and trusts that certificate: only for a throwaway machine (Windows Sandbox).
#   powershell -ExecutionPolicy Bypass -File windows-cygwin\test_msix.ps1 -Package ESP-r_X11-13.3.19.msix -Throwaway
# Run it on the machine that made the package: signtool is with the tools that build_installer.ps1 downloads.
# Exit code 0: all passed. Logs: folder -Log.
param(
  [Parameter(Mandatory = $true)][string]$Package,
  [string]$Groups = 'validation,exemplars,prj-menus,documentation,ashrae140,tm33',   # of ci_tests.sh; none: ''
  [string]$Log = "$PWD\windows_msix_logs",
  [int]$Minutes = 120,
  [switch]$Throwaway
)
$ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
if (-not $Throwaway) { 'This changes the machine: add -Throwaway if it is a sandbox.'; exit 2 }
New-Item -ItemType Directory -Force $Log | Out-Null; $Log = (Resolve-Path $Log).Path
. "$PSScriptRoot\test_common.ps1"
Remove-Item "$Log\summary.txt" -ErrorAction SilentlyContinue
$Shared = "$env:ProgramData\esp-r-test"; New-Item -ItemType Directory -Force $Shared | Out-Null

# ---- Sign a copy and install it
Add-Type -AssemblyName System.IO.Compression.FileSystem
$z = [IO.Compression.ZipFile]::OpenRead((Resolve-Path $Package).Path)
$r = New-Object IO.StreamReader $z.GetEntry('AppxManifest.xml').Open(); $x = ([xml]$r.ReadToEnd()).Package; $id = $x.Identity; $r.Close(); $z.Dispose()
$copy = "$env:TEMP\esp-r-test.msix"; Copy-Item -Force $Package $copy
$cert = New-SelfSignedCertificate -Type Custom -Subject $id.Publisher -KeyUsage DigitalSignature -CertStoreLocation Cert:\LocalMachine\My -TextExtension '2.5.29.37={text}1.3.6.1.5.5.7.3.3', '2.5.29.19={text}'
Export-Certificate -Cert $cert -FilePath "$env:TEMP\esp-r-test.cer" | Out-Null
Import-Certificate "$env:TEMP\esp-r-test.cer" -CertStoreLocation Cert:\LocalMachine\TrustedPeople | Out-Null
$signtool = (Get-ChildItem "$env:TEMP\esp-r-build\sdk-buildtools" -Recurse -Filter signtool.exe | Where-Object { $_.Directory.Name -eq 'x64' } | Select-Object -First 1).FullName
& $signtool sign /q /sm /sha1 $cert.Thumbprint /fd SHA256 $copy
if ($LASTEXITCODE -ne 0) { throw 'signtool failed' }
$t = Get-Date; Add-AppxPackage $copy
$p = Get-AppxPackage $id.Name; $f = $p.PackageFamilyName; $cyg = "$($p.InstallLocation)\cygwin"
Check ($p.Status -eq 'Ok') "install: $($p.Name) $($p.Version), $([int]((Get-Date) - $t).TotalSeconds) s"
$names = (Get-StartApps | Where-Object AppID -like "$f!*" | Sort-Object Name | ForEach-Object Name) -join ', '
Check ($names -eq "$($x.Properties.DisplayName), Terminal (Cygwin)") "Start menu: $names"

# ---- The window, opened as from the Start menu; the X server stops with it
$running = { param($n) @(Get-Process $n -ErrorAction SilentlyContinue | Where-Object { $_.Path -like "$($p.InstallLocation)\*" }) }
explorer.exe "shell:AppsFolder\$f!ESPr"
for ($i = 0; $i -lt 30 -and -not (& $running 'prj'); $i++) { Start-Sleep 1 }; Start-Sleep 5
Check ((& $running 'prj') -and (& $running 'XWin')) 'ESP-r opens from the Start menu'
& $running 'prj' | Stop-Process -Force
for ($i = 0; $i -lt 20 -and (& $running ('XWin', 'ESP-r')); $i++) { Start-Sleep 1 }
Check (-not (& $running ('XWin', 'ESP-r', 'bash'))) "the X server stops with the last ESP-r program ($i s)"

# ---- As ordinary users: all the modules, then the test suite, one account per group
Add-AppxProvisionedPackage -Online -PackagePath $copy -SkipLicense | Out-Null      # for all users
Copy-Item -Recurse -Force (Join-Path (Split-Path $PSScriptRoot) 'tester') "$Shared\tester"
$gb = (Get-CimInstance Win32_OperatingSystem).FreeVirtualMemory / 1MB; $cpu = [int]$env:NUMBER_OF_PROCESSORS   # as in test_installer.ps1
$parallel = [Math]::Max(1, [Math]::Min($cpu, [Math]::Floor($gb / 4)))
$sims = [int][Math]::Max(1, [Math]::Min([Math]::Floor($cpu / $parallel), 1 + [Math]::Floor(($gb / $parallel - 4) / 1.5)))
[IO.File]::WriteAllText("$Shared\group.sh", "export OMP_NUM_THREADS=$sims`nS=/cygdrive/c/ProgramData/esp-r-test`n" + @'
{ if [ $1 = modules ]; then
    x=0; n=0; id | grep -q '544(' && { echo "an administrator"; x=1; }
    for m in /opt/esp-r/bin/*.exe; do
      timeout 30 $m -help < /dev/null > /tmp/h.txt 2>&1; r=$?; n=$((n+1))
      if [ $r = 126 ] || [ $r = 127 ] || grep -q 'loading shared' /tmp/h.txt; then echo "$m: $(head -1 /tmp/h.txt)"; x=1; fi
    done; echo "$n modules start"; [ $n -gt 15 ] || x=1
    magick -size 40x40 xc:red /tmp/x.xwd && magick /tmp/x.xwd /tmp/x.png && magick /tmp/x.png /tmp/x.gif || x=1
    for d in /bin /opt/esp-r/bin; do touch $d/evil 2> /dev/null && { echo "the user can write in $d"; x=1; }; done
  else $S/tester/ci_tests.sh $1 /opt/esp-r /tmp/l; x=$?; cp -r /tmp/l $S/$1/logs; fi
} > $S/$1/group.txt 2>&1; echo $x > $S/$1/group.exit
'@.Replace("`r", '') + "`n")
$wait = [Collections.Queue]@(@('modules') + @($Groups -split ',' | Where-Object { $_ })); $on = @(); $k = 0; $end = (Get-Date).AddMinutes($Minutes)
"$parallel groups at a time, $sims simulations each ($([int]$gb) GB can be reserved)"
while ($wait.Count -or $on.Count) {
  while ($wait.Count -and $on.Count -lt $parallel) {
    $g = $wait.Dequeue(); $k++; $u = New-TestUser "esprmsix$k"
    # the programs of a package are started by Windows, not by this one: wait for the file
    $j = Start-As $u $g ("powershell -NoProfile -ExecutionPolicy Bypass -Command `"Add-AppxPackage -RegisterByFamilyName -MainPackage $f; " +
      "Invoke-CommandInDesktopPackage -PackageFamilyName $f -AppId ESPr -Command '$cyg\bin\bash.exe' -Args '/etc/esp-r/start.sh bash /cygdrive/c/ProgramData/esp-r-test/group.sh $g'; " +
      "while (-not (Test-Path '$Shared\$g\group.exit')) { Start-Sleep 1 }`"")
    $j | Add-Member Started (Get-Date); $on += $j
  }
  Start-Sleep 2; $still = @()
  foreach ($j in $on) {
    if (-not (Test-Path "$($j.Dir)\group.exit") -and -not $j.Process.HasExited -and (Get-Date) -lt $end) { $still += $j; continue }
    $x = "$(Get-Content "$($j.Dir)\group.exit" -ErrorAction SilentlyContinue)".Trim(); if (-not $x) { $x = 'none (stopped or out of time)' }
    Copy-Item -Recurse -Force "$($j.Dir)\logs" "$Log\$($j.Tag)" -ErrorAction SilentlyContinue
    Get-Content "$($j.Dir)\group.txt", "$($j.Dir)\out.txt" -ErrorAction SilentlyContinue | Set-Content "$Log\$($j.Tag).txt"
    Check ($x -eq '0') "$($j.Tag), as an ordinary user: exit $x, $([int]((Get-Date) - $j.Started).TotalMinutes) min"
    if ($j.Tag -eq 'modules') { Get-Content "$Log\modules.txt" | ForEach-Object { "     $_" } }
    Get-Content "$Log\$($j.Tag)\summary.txt" -ErrorAction SilentlyContinue | ForEach-Object { "     $_" }
  }
  $on = $still
}

# ---- Uninstall while it is open: the models stay
explorer.exe "shell:AppsFolder\$f!ESPr"; Start-Sleep 10
$model = "$env:USERPROFILE\ESP-r"; Set-Content "$model\keep.txt" 'model of the user'
Get-AppxProvisionedPackage -Online | Where-Object DisplayName -eq $id.Name | Remove-AppxProvisionedPackage -Online | Out-Null
Get-AppxPackage -AllUsers $id.Name | Remove-AppxPackage -AllUsers
for ($n = 1; $n -le $k; $n++) { Remove-TestUser "esprmsix$n" }
for ($i = 0; $i -lt 60 -and (Test-Path $cyg); $i++) { Start-Sleep 1 }
Check (-not (Get-AppxPackage -AllUsers $id.Name) -and -not (Test-Path $cyg)) 'uninstall while ESP-r is open: the package is gone'
Check (-not (Get-Process XWin, prj -ErrorAction SilentlyContinue)) 'uninstall: nothing of it is running'
Check (Test-Path "$model\keep.txt") 'uninstall: the models of the user are still there'
Remove-Item -Recurse -Force $Shared, $copy -ErrorAction SilentlyContinue
"==== $script:Failed failed; logs in $Log"
if ($script:Failed) { exit 1 }
