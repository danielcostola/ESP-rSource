# Builds the installer and tests it in Windows Sandbox: two blank Windows, one after the other,
# with no questions. This computer only gets the results, in -Work.
# Needs Windows 10/11 Pro, Enterprise or Education with the feature "Windows Sandbox" on, and
# about 8 GB of free memory. (A CI runner is already a throwaway machine: call
# build_installer.ps1 and test_installer.ps1 there, as .circleci/config.yml does.)
#   powershell -ExecutionPolicy Bypass -File windows-cygwin\sandbox.ps1 [-Do build|test|build,test]
param([string]$Do = 'build,test', [string]$Work = '', [int]$MemoryMB = 6144, [int]$Minutes = 240, [string]$TestOptions = '')
$ErrorActionPreference = 'Stop'
$src = Split-Path $PSScriptRoot
if (-not $Work) { $Work = Join-Path (Split-Path $src) 'esp-r-windows' }
$exe = "$env:SystemRoot\System32\WindowsSandbox.exe"
if (-not (Test-Path $exe)) { throw 'Windows Sandbox is not on (Settings: Turn Windows features on or off)' }
New-Item -ItemType Directory -Force "$Work\cygwin-packages", "$Work\output" | Out-Null
foreach ($job in $Do -split ',') {
  if (Get-Process WindowsSandboxServer, WindowsSandboxRemoteSession -ErrorAction SilentlyContinue) { throw 'Close the open Windows Sandbox first: only one can run' }
  $run = @'
$ErrorActionPreference = 'Continue'
robocopy C:\src-ro C:\ESP-r-source /E /XD C:\src-ro\.git /NFL /NDL /NP /NJH /NJS /MT:16 | Out-Null
$w = 'C:\ESP-r-source\windows-cygwin'
if ('@JOB@' -eq 'build') {
  powershell -NoProfile -ExecutionPolicy Bypass -File $w\build_installer.ps1 -Cache C:\work\cygwin-packages -Out C:\work\output *> C:\work\build.txt; $x = $LASTEXITCODE
  Copy-Item C:\ESP-r-source\build*.log C:\work -Force
} else {
  $s = (Get-ChildItem C:\work\output\ESP-r_X11-*-setup.exe | Sort-Object LastWriteTime | Select-Object -Last 1).FullName
  powershell -NoProfile -ExecutionPolicy Bypass -File $w\test_installer.ps1 -Setup $s -Throwaway -Log C:\work\test_logs @OPT@ *> C:\work\test.txt; $x = $LASTEXITCODE
}
Set-Content C:\work\@JOB@.exit $x
shutdown /s /t 5
'@
  $run.Replace('@JOB@', $job).Replace('@OPT@', $TestOptions) | Set-Content -Encoding ascii "$Work\$job.ps1"
  $map = { param($h, $s, $ro) "<MappedFolder><HostFolder>$h</HostFolder><SandboxFolder>$s</SandboxFolder><ReadOnly>$ro</ReadOnly></MappedFolder>" }
  "<Configuration><VGpu>Disable</VGpu><Networking>Enable</Networking><ClipboardRedirection>Disable</ClipboardRedirection><AudioInput>Disable</AudioInput><MemoryInMB>$MemoryMB</MemoryInMB><MappedFolders>$(& $map $src 'C:\src-ro' 'true')$(& $map $Work 'C:\work' 'false')</MappedFolders><LogonCommand><Command>powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File C:\work\$job.ps1</Command></LogonCommand></Configuration>" |
    Set-Content -Encoding ascii "$Work\$job.wsb"
  Remove-Item "$Work\$job.exit" -ErrorAction SilentlyContinue
  "$job started $(Get-Date -Format t); progress: $Work\$job.txt"
  Start-Process $exe "`"$Work\$job.wsb`""
  $end = (Get-Date).AddMinutes($Minutes)
  while (-not (Test-Path "$Work\$job.exit")) { if ((Get-Date) -gt $end) { throw "$job`: no result after $Minutes minutes" }; Start-Sleep 5 }
  $x = [int](Get-Content "$Work\$job.exit"); Get-Content "$Work\$job.txt" -Tail 40
  "$job finished: exit $x"; if ($x) { exit $x }
  while (Get-Process WindowsSandboxServer, WindowsSandboxRemoteSession -ErrorAction SilentlyContinue) { Start-Sleep 2 }
}
