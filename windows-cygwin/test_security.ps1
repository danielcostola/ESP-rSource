# Checks that other users of the computer cannot change an installed ESP-r, nor reach the
# files or windows of each other. Run as administrator (PowerShell):
#   test_security.ps1               only looks: permissions, owners, services, shortcuts. Safe anywhere.
#   test_security.ps1 -TwoUsers     also makes two ordinary accounts (esprtest1, esprtest2) that try to
#                                   attack the installation and each other, and deletes them at the end.
#                                   For a test computer.
# Exit code: number of failed checks. -Log: folder for summary.txt
param([string]$App = "$env:ProgramFiles\ESP-r_X11", [switch]$TwoUsers, [string]$Log = '')
$ErrorActionPreference = 'Stop'
. "$PSScriptRoot\test_common.ps1"
$cyg = "$App\cygwin"
if (-not (Test-Path "$cyg\bin\cygwin1.dll")) { "No ESP-r in $App"; exit 99 }

# ---- 1. Permissions and owners, by SID, of every file and folder
$trusted = 'S-1-5-18', 'S-1-5-32-544', 'S-1-5-80-956008885-3418522649-1831038044-1853292631-2271478464'  # SYSTEM, Administrators, TrustedInstaller
$write = [int][Security.AccessControl.FileSystemRights]'WriteData,AppendData,WriteExtendedAttributes,WriteAttributes,Delete,DeleteSubdirectoriesAndFiles,ChangePermissions,TakeOwnership' -bor 0x50000000
$sid = [Security.Principal.SecurityIdentifier]
$n = 0; $weak = @(); $owner = @(); $deny = @(); $links = @()
foreach ($i in @(Get-Item -Force $App) + @(Get-ChildItem $App -Recurse -Force)) {
  $n++; $a = $i.GetAccessControl('Access,Owner')
  if ($i.Attributes -band [IO.FileAttributes]::ReparsePoint) { $links += $i.FullName }
  if ($trusted -notcontains $a.GetOwner($sid).Value) { $owner += $i.FullName }
  foreach ($r in $a.GetAccessRules($true, $true, $sid)) {
    if ($r.AccessControlType -eq 'Deny') { $deny += $i.FullName }
    elseif ($trusted -notcontains $r.IdentityReference.Value -and ([int]$r.FileSystemRights -band $write)) { $weak += "$($i.FullName) ($($r.IdentityReference))" }
  }
}
Check ($weak.Count -eq 0)  "permissions: only administrators can change the $n files and folders $($weak | Select-Object -First 3)"
Check ($owner.Count -eq 0) "owners: SYSTEM or Administrators $($owner | Select-Object -First 3)"
Check ($deny.Count -eq 0)  "no deny entries $($deny | Select-Object -First 3)"
Check ($links.Count -eq 0) "no links to other folders $($links | Select-Object -First 3)"
Check (Get-Item -Force $App).GetAccessControl('Access').AreAccessRulesProtected 'the folder does not inherit permissions'

# ---- 2. Settings of Cygwin
$fstab = [IO.File]::ReadAllText("$cyg\etc\fstab")
Check ($fstab -match '(?m)^none /tmp usertemp \S*noacl') '/tmp is the temporary folder of each user'
Check ([IO.File]::ReadAllText("$cyg\etc\nsswitch.conf") -match '(?m)^db_home: windows') 'home folders are the Windows profiles'
$left = @('tmp','home','var','etc\fstab.d','etc\profile.d','etc\postinstall' | Where-Object { Test-Path "$cyg\$_" } | ForEach-Object { Get-ChildItem "$cyg\$_" -Recurse -Force })
Check ($left.Count -eq 0) "nothing in the shared tmp, home, var, fstab.d $($left | Select-Object -First 3)"

# ---- 3. Nothing runs by itself, nothing leads to another folder
Check (-not (Get-CimInstance Win32_Service | Where-Object { $_.PathName -match 'ESP-r|cygwin' })) 'no services'
Check (-not (Get-ScheduledTask | Where-Object { $_.Actions.Execute -match 'ESP-r|cygwin' })) 'no scheduled tasks'
$run = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run' | ForEach-Object { (Get-ItemProperty $_ -ErrorAction SilentlyContinue).PSObject.Properties.Value }
Check (-not ($run -match 'ESP-r|cygwin')) 'nothing starts with Windows'
Check ([Environment]::GetEnvironmentVariable('Path', 'Machine') -notmatch 'ESP-r|cygwin') 'the PATH of Windows was not changed'
$sh = New-Object -ComObject WScript.Shell; $menu = "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\ESP-r for Windows (X11 edition)"
$lnk = @(Get-ChildItem $menu -Filter *.lnk | ForEach-Object { $sh.CreateShortcut($_.FullName) })
Check ($lnk.Count -eq 3 -and -not ($lnk | Where-Object { -not $_.TargetPath.StartsWith("$App\") -or -not $_.WorkingDirectory.StartsWith($App) -and $_.WorkingDirectory })) "Start menu: $(($lnk | ForEach-Object { [IO.Path]::GetFileNameWithoutExtension($_.FullName) }) -join ', '), all in $App"

if ($TwoUsers) {
  # ---- 4. Two ordinary users
  $names = 'esprtest1', 'esprtest2'
  $Shared = "$env:ProgramData\esp-r-security-test"; New-Item -ItemType Directory -Force $Shared | Out-Null
  try {
    $u1 = New-TestUser $names[0]; $u2 = New-TestUser $names[1]
    # every place of the installation: create, replace, rename and delete must all be refused
    $places = '', 'cygwin', 'cygwin\bin', 'cygwin\etc', 'cygwin\etc\esp-r', 'cygwin\etc\fonts', 'cygwin\usr', 'cygwin\usr\share', 'cygwin\lib', 'cygwin\home', 'cygwin\tmp', 'cygwin\opt', 'cygwin\opt\esp-r', 'cygwin\opt\esp-r\bin', 'cygwin\opt\esp-r\databases', 'cygwin\opt\esp-r\training'
    $files = 'ESP-r.exe', 'esp-r.bat', 'cygwin\bin\cygwin1.dll', 'cygwin\bin\bash.exe', 'cygwin\bin\XWin.exe', 'cygwin\etc\fstab', 'cygwin\etc\nsswitch.conf', 'cygwin\etc\bash.bashrc', 'cygwin\etc\esp-r\start.sh', 'cygwin\opt\esp-r\bin\prj.exe', 'cygwin\opt\esp-r\databases\optics.db', 'cygwin\opt\esp-r\default'
    $t = ''
    foreach ($p in $places) { $t += "(echo x> `"$App\$p\version.dll`") 2>nul && echo OPEN create in $p\`nmkdir `"$App\$p\esprtest1`" 2>nul && echo OPEN folder in $p\`n" }
    foreach ($f in $files) { $l = Split-Path -Leaf $f
      $t += "(type nul >> `"$App\$f`") 2>nul && echo OPEN change $f`nren `"$App\$f`" x-$l 2>nul && echo OPEN rename $f`ndel /q `"$App\$f`" 2>nul`nif not exist `"$App\$f`" echo OPEN delete $f`nicacls `"$App\$f`" /grant *S-1-1-0:F >nul 2>&1 && echo OPEN permissions $f`n" }
    $t += "mkdir `"$cyg\etc\fstab.d`" 2>nul && echo OPEN fstab.d`nren `"$App`" ESP-r.old 2>nul && echo OPEN rename the folder`necho tried"
    $r = @(Wait-As (Start-As $u2 'attack' $t) 90)
    Check ($r -contains 'tried' -and -not ($r -cmatch '^(OPEN |TIMEOUT)')) "a user cannot create, change, rename or delete in $($places.Count) folders and $($files.Count) files $($r -cmatch '^OPEN ' | Select-Object -First 5)"

    # both: prompt, home, temporary folder, prj in text mode
    $sh1 = @'
echo home=$HOME; echo tmp=$(cygpath -m /tmp); echo model=$PWD; echo db=$(getent passwd 2>/dev/null | head -1)
echo mine > /tmp/esprtest.txt && echo tmp-ok; mkdir -p secret && echo mine > secret/m.cfg && echo model-ok
printf '%s\n' - - | prj -mode text | grep -c 'Project manager of ESP-r'
'@ -replace "`r", ''
    [IO.File]::WriteAllText("$Shared\who.sh", $sh1)
    $w = "`"$cyg\bin\bash.exe`" /etc/esp-r/start.sh bash `"$Shared\who.sh`""
    $j1 = Start-As $u1 'who1' $w; $j2 = Start-As $u2 'who2' $w
    $k = 0
    foreach ($j in $j1, $j2) { $r = @(Wait-As $j 60); $nm = $names[$k]; $k++
      Check ($r -contains "home=/home/$nm" -and $r -contains "model=/home/$nm/ESP-r" -and $r -match "^tmp=C:/Users/$nm/" -and $r -contains 'tmp-ok' -and $r -contains 'model-ok' -and $r -contains '1') "$nm`: prompt and prj work; home, models and /tmp in the own profile"
    }

    # user 1 opens ESP-r; user 2 tries to reach their files and windows
    $j = Start-As $u1 'gui1' "start `"`" `"$App\ESP-r.exe`""
    [void](Wait-As $j 30); $x = $null
    for ($i = 0; $i -lt 40 -and -not $x; $i++) { Start-Sleep 1; $x = Get-Process XWin -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowTitle -match 'Project Manager' } }
    Check ([bool]$x) 'the window of ESP-r opens for an ordinary user'
    $d = ":$((Get-Process -Id $PID).SessionId)"
    $r = @(Wait-As (Start-As $u1 'own' "set DISPLAY=$d`n`"$cyg\bin\bash.exe`" /etc/esp-r/start.sh --here bash -c `"timeout 15 import -window root /tmp/a.png && echo captured`"") 40)
    Check ($r -contains 'captured') 'the user can capture their own windows (so the next check means something)'
    $t = "for %%f in (`"C:\Users\esprtest1\ESP-r\secret\m.cfg`" `"C:\Users\esprtest1\AppData\Local\Temp\esprtest.txt`" `"C:\Users\esprtest1\AppData\Local\Temp\.X11-unix\X$($d.Substring(1))`") do (type %%f >nul 2>&1 && echo OPEN read %%f)`n" +
         "(echo x> C:\Users\esprtest1\ESP-r\evil.cfg) 2>nul && echo OPEN write model`n" +
         "(echo x> C:\Users\esprtest1\AppData\Local\Temp\evil) 2>nul && echo OPEN write tmp`n" +
         "(echo x> C:\Users\esprtest1\.bashrc) 2>nul && echo OPEN write home`n" +
         "set DISPLAY=$d`n`"$cyg\bin\bash.exe`" /etc/esp-r/start.sh --here bash -c `"mkdir -p /tmp/.X11-unix; cp /cygdrive/c/Users/esprtest1/AppData/Local/Temp/.X11-unix/X* /tmp/.X11-unix/ && echo OPEN socket; timeout 15 import -window root /tmp/a.png && echo OPEN window`"`necho tried"
    $r = @(Wait-As (Start-As $u2 'spy' $t) 60)
    Check ($r -contains 'tried' -and -not ($r -cmatch '^(OPEN |TIMEOUT)')) "another user cannot reach the models, temporary files or windows $($r -cmatch '^OPEN ' | Select-Object -First 5)"
    $acl = @((Get-Item -Force 'C:\Users\esprtest1\ESP-r').GetAccessControl('Access').GetAccessRules($true, $true, $sid) | ForEach-Object { $_.IdentityReference.Value } | Sort-Object -Unique)
    $ok1 = (Get-LocalUser esprtest1).SID.Value
    Check (-not ($acl | Where-Object { $_ -notin $ok1, 'S-1-5-18', 'S-1-5-32-544' })) 'the folder of the models is open only to its user and the administrators'

    # after the last window is closed no Cygwin process, and so no shared memory, is left
    Get-Process prj -ErrorAction SilentlyContinue | Where-Object { $_.Path -like "$cyg\*" } | Stop-Process -Force
    for ($i = 0; $i -lt 30 -and (Get-Process XWin, bash, prj, ESP-r -ErrorAction SilentlyContinue); $i++) { Start-Sleep 1 }
    $p = @(Get-Process | Where-Object { $_.Path -like "$App\*" })
    Check ($p.Count -eq 0) "ESP-r closed: no process left, so Windows has deleted the shared memory of Cygwin $($p.Name)"
  } finally {
    foreach ($nm in $names) { Remove-TestUser $nm }
    Remove-Item -Recurse -Force $Shared -ErrorAction SilentlyContinue
  }
}
"$script:Failed failed"
exit $script:Failed
