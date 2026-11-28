#define AppName "Safe USB Eject"
#define AppVersion "0.2.7"
#define AppPublisher "Talented Creative Design / TCDOVERLORD"
#define AppExe "SafeUSB-Eject.exe"
[Setup]
AppId=TCDOVERLORD.SafeUSBEject
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
AppPublisherURL=https://github.com/tcdoverlord/Windows-USB-Safe-Eject
AppSupportURL=https://github.com/tcdoverlord/Windows-USB-Safe-Eject/issues
DefaultDirName={localappdata}\Programs\TCD\Safe USB Eject
DisableDirPage=yes
DefaultGroupName=Safe USB Eject
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
OutputDir=installer-output
OutputBaseFilename=SafeUSB-Eject-Setup-0.2.7
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
SetupIconFile=assets\branding\SafeUSB-Eject.ico
UninstallDisplayIcon={app}\{#AppExe}
LicenseFile=LICENSE
CloseApplications=yes
RestartApplications=no
[Tasks]
Name: "desktopicon"; Description: "Create a desktop shortcut"; Flags: unchecked
[Files]
Source: "dist\SafeUSB-Eject.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "dist\scripts\Safe-USB-Eject.ps1"; DestDir: "{app}\scripts"; Flags: ignoreversion
Source: "assets\branding\SafeUSB-Eject.ico"; DestDir: "{app}"; Flags: ignoreversion
Source: "LICENSE"; DestDir: "{app}"; Flags: ignoreversion
[Dirs]
Name: "{app}\logs"; Flags: uninsneveruninstall
[Icons]
Name: "{userprograms}\Safe USB Eject"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"; IconFilename: "{app}\SafeUSB-Eject.ico"
Name: "{userdesktop}\Safe USB Eject"; Filename: "{app}\{#AppExe}"; WorkingDir: "{app}"; IconFilename: "{app}\SafeUSB-Eject.ico"; Tasks: desktopicon
[Run]
Filename: "{app}\{#AppExe}"; Description: "Launch Safe USB Eject"; Flags: nowait postinstall skipifsilent runasoriginaluser
