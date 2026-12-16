#define AppName "ScreenX"
#ifndef AppVersion
#define AppVersion "5.1"
#endif
#define BuildDir AddBackslash(SourcePath) + "work\build-win64\dist"
#define ServerPath AddBackslash(SourcePath) + "work\build-server\server\scrcpy-server"

[Setup]
AppId={{7F14A73E-5CB6-4E15-89F9-2D9491175D2A}
AppName={#AppName}
AppVersion={#AppVersion}
AppVerName={#AppName} {#AppVersion}
AppPublisher=ScreenX (based on scrcpy)
AppCopyright=Copyright Genymobile and Romain Vimont; see LICENSE
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
UninstallDisplayIcon={app}\ScreenX.exe
LicenseFile=..\LICENSE
SetupIconFile=..\app\data\screenx.ico
OutputDir=output
OutputBaseFilename=ScreenX-Setup-v{#AppVersion}
WizardStyle=modern
Compression=lzma2
SolidCompression=yes
PrivilegesRequired=admin
DisableProgramGroupPage=yes
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[CustomMessages]
english.CreateDesktopShortcut=Create a desktop shortcut
spanish.CreateDesktopShortcut=Crear un acceso directo en el escritorio
english.AdditionalShortcuts=Additional shortcuts:
spanish.AdditionalShortcuts=Accesos directos adicionales:
english.LaunchScreenX=Launch ScreenX
spanish.LaunchScreenX=Iniciar ScreenX

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopShortcut}"; GroupDescription: "{cm:AdditionalShortcuts}"; Flags: unchecked

[Files]
Source: "{#BuildDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "{#ServerPath}"; DestDir: "{app}"; DestName: "scrcpy-server"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\ScreenX.exe"; WorkingDir: "{app}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\ScreenX.exe"; WorkingDir: "{app}"; Tasks: desktopicon

[Run]
Filename: "{app}\ScreenX.exe"; Description: "{cm:LaunchScreenX}"; Flags: postinstall nowait skipifsilent
