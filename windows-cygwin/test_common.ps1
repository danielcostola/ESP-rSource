# Shared by test_security.ps1 and test_installer.ps1 (dot-sourced)
$script:Failed = 0
function Check($ok, $text) {
  if ($ok) { $s = "PASS $text" } else { $s = "FAIL $text"; $script:Failed++ }
  $s; if ($Log) { Add-Content -Encoding ascii "$Log\summary.txt" $s }
}
# Ordinary accounts made for the tests, with a random password that is not shown or kept
function New-TestUser($name) {
  $chars = [char[]]'abcdefghijkmnpqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789'
  $b = New-Object byte[] 24; $rng = [Security.Cryptography.RandomNumberGenerator]::Create(); $rng.GetBytes($b)
  $pw = ConvertTo-SecureString ((-join ($b | ForEach-Object { $chars[$_ % $chars.Length] })) + 'aA1!') -AsPlainText -Force
  if (Get-LocalUser $name -ErrorAction SilentlyContinue) { throw "The account $name already exists" }
  New-LocalUser -Name $name -Password $pw -Description 'ESP-r test' | Out-Null
  Add-LocalGroupMember -SID S-1-5-32-545 -Member $name      # Users
  New-Object Management.Automation.PSCredential $name, $pw
}
function Remove-TestUser($name) {
  $u = Get-LocalUser $name -ErrorAction SilentlyContinue; if (-not $u) { return }
  Get-CimInstance Win32_Process | Where-Object { $_.SessionId -ne $null } | ForEach-Object {
    $o = Invoke-CimMethod -InputObject $_ -MethodName GetOwner -ErrorAction SilentlyContinue
    if ($o.User -eq $name) { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue } }
  Start-Sleep 1
  Get-CimInstance Win32_UserProfile | Where-Object { $_.SID -eq $u.SID.Value } | Remove-CimInstance -ErrorAction SilentlyContinue
  Remove-LocalUser $name
}
# Start a batch text as another user; Wait-As returns its output
function Start-As($cred, $tag, $text) {
  $d = "$Shared\$tag"; New-Item -ItemType Directory -Force $d | Out-Null
  icacls $d /grant '*S-1-5-32-545:(OI)(CI)M' | Out-Null
  Set-Content -Encoding ascii "$d\run.cmd" ("@echo off`r`n" + ($text -replace "`r?`n", "`r`n") + "`r`n> `"$d\exit.txt`" echo %errorlevel%")
  $p = Start-Process cmd.exe "/c `"`"$d\run.cmd`" > `"$d\out.txt`" 2>&1`"" -Credential $cred -LoadUserProfile -WorkingDirectory $d -WindowStyle Hidden -PassThru
  [pscustomobject]@{ Process = $p; Dir = $d; Tag = $tag }
}
function Wait-As($job, $seconds = 60) {
  $end = (Get-Date).AddSeconds($seconds)
  while (-not (Test-Path "$($job.Dir)\exit.txt") -and (Get-Date) -lt $end) { Start-Sleep -Milliseconds 300 }
  if (-not (Test-Path "$($job.Dir)\exit.txt")) { 'TIMEOUT' }
  Get-Content "$($job.Dir)\out.txt" -ErrorAction SilentlyContinue
}
