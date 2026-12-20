; Inno Setup 6 script - creates installer\GaugeCalibration_Setup.exe
#define AppName "Gauge Calibration Management System"
#define AppVer "1.3.0"
[Setup]
AppId={{6B0E4C1A-52E3-4F55-9D3A-6C1C7E0A9B11}
AppName={#AppName}
AppVersion={#AppVer}
AppPublisher=Matchless Engineering Pvt. Ltd.
SetupIconFile=gcms\assets\gcms.ico
UninstallDisplayIcon={app}\GCMS.exe
DefaultDirName={autopf}\GCMS
DefaultGroupName=GCMS
OutputDir=installer
OutputBaseFilename=GaugeCalibration_Setup
Compression=lzma2
SolidCompression=yes
ArchitecturesInstallIn64BitMode=x64compatible
PrivilegesRequired=admin
WizardStyle=modern
UninstallDisplayName={#AppName}
DisableProgramGroupPage=yes
[Tasks]
Name: "desktopicon"; Description: "Create a &desktop shortcut"; GroupDescription: "Shortcuts:"
[Files]
Source: "dist\GCMS\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion
Source: "docs\*.pdf"; DestDir: "{app}\docs"; Flags: ignoreversion skipifsourcedoesntexist
[Icons]
Name: "{group}\GCMS"; Filename: "{app}\GCMS.exe"
Name: "{group}\Uninstall GCMS"; Filename: "{uninstallexe}"
Name: "{autodesktop}\GCMS"; Filename: "{app}\GCMS.exe"; Tasks: desktopicon
[Run]
Filename: "{app}\GCMS.exe"; Description: "Start GCMS now"; Flags: nowait postinstall skipifsilent
[Messages]
; Data (database, backups) lives in %APPDATA%\GCMS and is NOT removed on uninstall.
