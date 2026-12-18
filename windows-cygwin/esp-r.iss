; Inno Setup script for the ESP-r Windows installer (bundle from make_bundle.sh).
; Build on Windows: iscc /DBundle=C:\path\esp-r-win /DAppVersion=13.3.18 windows-cygwin\esp-r.iss
#ifndef AppVersion
  #define AppVersion "dev"
#endif
#ifndef Bundle
  #define Bundle "esp-r-win"
#endif
[Setup]
AppName=ESP-r
AppVersion={#AppVersion}
AppPublisher=ESP-r community
DefaultDirName={autopf}\ESP-r
DefaultGroupName=ESP-r
OutputBaseFilename=esp-r-{#AppVersion}-setup
Compression=lzma2/max
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequiredOverridesAllowed=dialog
LicenseFile=..\src\GPL.txt
[Files]
Source: "{#Bundle}\*"; DestDir: "{app}"; Flags: recursesubdirs createallsubdirs ignoreversion
[Icons]
Name: "{group}\ESP-r Project Manager"; Filename: "{app}\esp-r.bat"; WorkingDir: "{userdocs}"; Flags: runminimized
Name: "{group}\Uninstall ESP-r"; Filename: "{uninstallexe}"
Name: "{autodesktop}\ESP-r"; Filename: "{app}\esp-r.bat"; WorkingDir: "{userdocs}"; Flags: runminimized; Tasks: desktopicon
[Tasks]
Name: desktopicon; Description: "Desktop shortcut"; Flags: unchecked
