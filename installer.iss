#define MyAppName "SerialX Shell"
; La versione arriva dal workflow; questo valore serve solo per le build a mano
#ifndef MyAppVersion
  #define MyAppVersion "0.0.0"
#endif
#define MyAppPublisher "PredestinatoNew"
#define MyAppExeName "serialx_shell.exe"
#define MyAppURL "https://github.com/SerialXProject/serialx-shell"

[Setup]
AppId={{B30DD781-DF35-4A6D-83EB-2B38168D1FF5}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}/issues
DefaultDirName={autopf}\SerialXShell
DisableProgramGroupPage=yes
UninstallDisplayIcon={app}\{#MyAppExeName}
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
ChangesAssociations=yes
OutputDir=windows
OutputBaseFilename=serialx-shell-{#MyAppVersion}-windows-x64-setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "italian"; MessagesFile: "compiler:Languages\Italian.isl"

[Files]
Source: "dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"

[Registry]
; Associa .serialx e .serialx_jit allo stesso tipo di file
Root: HKA; Subkey: "Software\Classes\.serialx"; ValueType: string; ValueName: ""; ValueData: "SerialX.File"; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\.serialx_jit"; ValueType: string; ValueName: ""; ValueData: "SerialX.File"; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\SerialX.File"; ValueType: string; ValueName: ""; ValueData: "SerialX Shell Script"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\SerialX.File\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\{#MyAppExeName},0"
Root: HKA; Subkey: "Software\Classes\SerialX.File\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" -f ""%1"""

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent