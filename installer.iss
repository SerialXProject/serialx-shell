#define MyAppName "SerialXShell"
#define MyAppVersion "1.0.0"
#define MyAppPublisher "PredestinatoNew"
#define MyAppExeName "serialx_shell.exe"

[Setup]
AppId={{B30DD781-DF35-4A6D-83EB-2B38168D1FF5}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\{#MyAppName}
DisableProgramGroupPage=yes
OutputDir=windows
OutputBaseFilename=SerialXShell_Setup
Compression=lzma
SolidCompression=yes
WizardStyle=modern

[Files]
; Copia l'eseguibile compilato nella cartella di installazione
Source: "dist\{#MyAppExeName}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppName}.ico"

[Registry]
; 1. Associa l'estensione .serialx alla classe di file SerialX.File
Root: HKA; Subkey: "Software\Classes\.serialx"; ValueType: string; ValueName: ""; ValueData: "SerialX.File"; Flags: uninsdeletevalue

; 2. Definisce la descrizione del tipo di file
Root: HKA; Subkey: "Software\Classes\SerialX.File"; ValueType: string; ValueName: ""; ValueData: "SerialX Shell Script"; Flags: uninsdeletekey

; 3. Imposta il comando di apertura passandogli il flag "-f" prima del percorso del file (%1)
Root: HKA; Subkey: "Software\Classes\SerialX.File\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\{#MyAppExeName}"" -f ""%1"""; Flags: uninsdeletekey

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent