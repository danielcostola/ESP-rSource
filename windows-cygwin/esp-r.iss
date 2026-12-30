; Inno Setup script for the ESP-r Windows installer (bundle from make_bundle.sh; run by
; build_installer.ps1). One page, no questions; silent: ESP-r_X11-<version>-setup.exe /VERYSILENT
; How the installation is protected: see SECURITY.md.
#ifndef AppVersion
  #define AppVersion "dev"
#endif
#ifndef Bundle
  #define Bundle "esp-r-win"
#endif
#ifndef EspMB
  #define EspMB 0
#endif
#ifndef CygwinMB
  #define CygwinMB 0
#endif
[Setup]
; The GTK edition has a name, folder and AppId of its own, so that both can be installed
AppId=ESP-r_X11
AppName=ESP-r for Windows (X11 edition)
UninstallDisplayName=ESP-r for Windows (X11 edition)
AppVersion={#AppVersion}
AppPublisher=ESRU
AppCopyright=ESRU, University of Strathclyde (GNU GPL)
VersionInfoCompany=ESRU
DefaultDirName={autopf}\ESP-r_X11
DefaultGroupName=ESP-r for Windows (X11 edition)
OutputBaseFilename=ESP-r_X11-{#AppVersion}-setup
SetupIconFile={#Bundle}\esp-r.ico
UninstallDisplayIcon={app}\esp-r.ico
Compression=lzma2/max
SolidCompression=yes
MinVersion=10.0
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
; For all users, as administrator. Only with /CURRENTUSER: a private copy of one user.
PrivilegesRequired=admin
PrivilegesRequiredOverridesAllowed=commandline
; build_installer.ps1 -SignCommand
#ifdef Sign
SignTool=espr
SignedUninstaller=yes
#endif
; Nothing to choose: an earlier, unprotected folder is not used again
DisableDirPage=yes
DisableProgramGroupPage=yes
UsePreviousAppDir=no
UsePreviousGroup=no
DirExistsWarning=no
; ESP-r is closed by the code below
CloseApplications=no
[Dirs]
Name: "{app}"; Flags: uninsalwaysuninstall
[Files]
Source: "{#Bundle}\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion
[Icons]
; The flag: Start would show new entries a second time, outside the folder of ESP-r
Name: "{group}\ESP-r for Windows (X11 edition)"; Filename: "{app}\ESP-r.exe"; WorkingDir: "{app}"; Flags: excludefromshowinnewinstall
Name: "{group}\Terminal (Cygwin)"; Filename: "{app}\ESP-r.exe"; Parameters: "--terminal"; WorkingDir: "{app}"; Flags: excludefromshowinnewinstall
Name: "{group}\Uninstall ESP-r for Windows (X11 edition)"; Filename: "{uninstallexe}"; Parameters: "/SILENT"; IconFilename: "{app}\esp-r.ico"; Flags: excludefromshowinnewinstall
[UninstallDelete]
Type: filesandordirs; Name: "{app}\cygwin"
Type: dirifempty; Name: "{app}"
[Code]
const
  UninstallKey = 'Software\Microsoft\Windows\CurrentVersion\Uninstall\ESP-r_X11_is1';
  Installations = 'SOFTWARE\Cygwin\Installations';

function UpdateReadyMemo(Space, NewLine, MemoUserInfoInfo, MemoDirInfo, MemoTypeInfo,
  MemoComponentsInfo, MemoGroupInfo, MemoTasksInfo: String): String;
begin
  Result := 'ESP-r for Windows (X11 edition) {#AppVersion}' + NewLine + NewLine +
    'Folder:' + NewLine + Space + ExpandConstant('{app}') + NewLine + NewLine +
    'Disk space: {#EspMB + CygwinMB} MB' + NewLine +
    Space + 'ESP-r {#EspMB} MB, Cygwin (included, only used by ESP-r) {#CygwinMB} MB' + NewLine;
  if RegKeyExists(HKA, UninstallKey) then
    Result := Result + NewLine + 'The ESP-r already installed is closed and replaced.' + NewLine +
      'Your models and settings stay.' + NewLine;
end;

{ True for a folder inside Program Files, where only administrators can write }
function InProgramFiles(Dir: String): Boolean;
begin
  Dir := Lowercase(AddBackslash(ExpandFileName(Dir)));
  Result := (Pos(Lowercase(AddBackslash(ExpandConstant('{commonpf64}'))), Dir) = 1) or
            (Pos(Lowercase(AddBackslash(ExpandConstant('{commonpf32}'))), Dir) = 1);
end;

{ Stop the programs of an ESP-r folder, and only those; not its uninstaller }
procedure StopPrograms(Dir: String);
var
  Code: Integer;
begin
  StringChangeEx(Dir, '''', '''''', True);
  Exec(ExpandConstant('{sys}\WindowsPowerShell\v1.0\powershell.exe'),
    '-NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "$d = ''' + AddBackslash(Dir) + '''; ' +
    'for ($i = 0; $i -lt 10; $i++) { $p = @(Get-Process | Where-Object { $_.Path -and ' +
    '$_.Path.StartsWith($d, ''OrdinalIgnoreCase'') -and $_.Name -notlike ''unins*'' -and $_.Name -notlike ''_unins*'' }); ' +
    'if (-not $p) { break }; $p | Stop-Process -Force -ErrorAction SilentlyContinue; Start-Sleep -Milliseconds 300 }"',
    ExpandConstant('{sys}'), SW_HIDE, ewWaitUntilTerminated, Code);
end;

function FolderIsEmpty(Dir: String): Boolean;
var
  F: TFindRec;
begin
  Result := True;
  if FindFirst(AddBackslash(Dir) + '*', F) then
  try
    repeat
      if (F.Name <> '.') and (F.Name <> '..') then Result := False;
    until not FindNext(F);
  finally
    FindClose(F);
  end;
end;

function RemoveEarlierVersion: String;
var
  S, Dir, Exe: String;
  Code, I: Integer;
begin
  Result := '';
  if not RegQueryStringValue(HKA, UninstallKey, 'UninstallString', S) then Exit;
  if Copy(S, 1, 1) = '"' then begin Delete(S, 1, 1); Exe := Copy(S, 1, Pos('"', S) - 1); end
  else Exe := S;
  if not FileExists(Exe) then Exit;
  Dir := ExtractFileDir(Exe);
  if IsAdminInstallMode and not InProgramFiles(Dir) then begin
    { users may have changed it: do not run it as administrator }
    Result := 'An ESP-r installed in ' + Dir + ' must be removed first: that folder is not protected ' +
      'from changes by other users.';
    Exit;
  end;
  StopPrograms(Dir);
  if not Exec(Exe, '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART', ExpandConstant('{sys}'), SW_HIDE, ewWaitUntilTerminated, Code) then
    Result := 'The ESP-r in ' + Dir + ' could not be removed: ' + SysErrorMessage(Code);
  for I := 1 to 120 do begin
    if not RegKeyExists(HKA, UninstallKey) and not FileExists(Exe) then Break;
    Sleep(500);
  end;
end;

{ Runs before any file is copied; a text as result stops the setup (silent: exit code 7 or 8) }
function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  App: String;
  Code: Integer;
begin
  App := ExpandConstant('{app}');
  if IsAdminInstallMode and not InProgramFiles(App) then begin
    Result := 'ESP-r for all users can only be installed inside ' + ExpandConstant('{commonpf64}') +
      ': in other folders, users could change its programs.';
    Exit;
  end;
  Result := RemoveEarlierVersion;
  if Result <> '' then Exit;
  if DirExists(App) and not FolderIsEmpty(App) then begin
    Result := 'The folder ' + App + ' already exists and has files that are not of an installed ESP-r. ' +
      'Nothing was changed. Move or delete that folder, then run this setup again.';
    Exit;
  end;
  { a new folder: an empty one may have another owner or be a link to somewhere else }
  if DirExists(App) and not RemoveDir(App) then begin
    Result := 'The empty folder ' + App + ' could not be replaced.';
    Exit;
  end;
  if not ForceDirectories(App) then begin
    Result := 'The folder ' + App + ' could not be created.';
    Exit;
  end;
  if IsAdminInstallMode then begin
    { Full control for SYSTEM and Administrators, read and execute for Users, nothing else.
      By SID: the names of the groups depend on the language of Windows. }
    if not Exec(ExpandConstant('{sys}\icacls.exe'), '"' + App + '" /inheritance:r /grant:r *S-1-5-18:(OI)(CI)F ' +
        '*S-1-5-32-544:(OI)(CI)F *S-1-5-32-545:(OI)(CI)RX', '', SW_HIDE, ewWaitUntilTerminated, Code) or (Code <> 0) or
       not Exec(ExpandConstant('{sys}\icacls.exe'), '"' + App + '" /setowner *S-1-5-32-544',
        '', SW_HIDE, ewWaitUntilTerminated, Code) or (Code <> 0) then begin
      RemoveDir(App);
      Result := 'The permissions of ' + App + ' could not be set.';
    end;
  end;
end;

procedure CurStepChanged(CurStep: TSetupStep);
var
  S: String;
begin
  { Settings > Apps > Uninstall: with no further questions }
  if (CurStep = ssPostInstall) and RegQueryStringValue(HKA, UninstallKey, 'UninstallString', S) then
    RegWriteStringValue(HKA, UninstallKey, 'UninstallString', S + ' /SILENT');
end;

function InitializeUninstall: Boolean;
begin
  StopPrograms(ExpandConstant('{app}'));
  Result := True;
end;

{ Cygwin notes its folder in the registry when an administrator runs it: delete the note of this one }
procedure DeleteCygwinNote(Root: Integer);
var
  Names: TArrayOfString;
  S: String;
  I: Integer;
begin
  if RegGetValueNames(Root, Installations, Names) then
    for I := 0 to GetArrayLength(Names) - 1 do
      if RegQueryStringValue(Root, Installations, Names[I], S) and
         (Pos(Lowercase(ExpandConstant('{app}\cygwin')), Lowercase(S)) > 0) then
        RegDeleteValue(Root, Installations, Names[I]);
  RegDeleteKeyIfEmpty(Root, Installations);
  RegDeleteKeyIfEmpty(Root, 'SOFTWARE\Cygwin');
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usPostUninstall then begin
    DeleteCygwinNote(HKA);
    DeleteCygwinNote(HKCU);
  end;
end;
