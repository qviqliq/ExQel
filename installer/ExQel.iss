; Установщик ExQel. Ставится для текущего пользователя, права администратора не нужны.
[Setup]
AppId={{6B0E9C54-3F5A-4E0B-9C1D-7A2E4D8F1B36}
AppName=ExQel
AppVersion=0.1.0
DefaultDirName={autopf}\ExQel
DefaultGroupName=ExQel
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir=..\dist
OutputBaseFilename=ExQel-Setup
SetupIconFile=..\assets\exqel.ico
UninstallDisplayIcon={app}\ExQel.exe
ChangesAssociations=yes
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "ru"; MessagesFile: "compiler:Languages\Russian.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "..\dist\ExQel.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\dist\vcruntime140*.dll"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\ExQel"; Filename: "{app}\ExQel.exe"; WorkingDir: "{userdocs}"
Name: "{autodesktop}\ExQel"; Filename: "{app}\ExQel.exe"; WorkingDir: "{userdocs}"; Tasks: desktopicon

[Registry]
Root: HKA; Subkey: "Software\Classes\.exqel"; ValueType: string; ValueData: "ExQel.Book"; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\ExQel.Book"; ValueType: string; ValueData: "Таблица ExQel"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\ExQel.Book\DefaultIcon"; ValueType: string; ValueData: "{app}\ExQel.exe,0"
Root: HKA; Subkey: "Software\Classes\ExQel.Book\shell\open\command"; ValueType: string; ValueData: """{app}\ExQel.exe"" ""%1"""

[Run]
Filename: "{app}\ExQel.exe"; Description: "{cm:LaunchProgram,ExQel}"; WorkingDir: "{userdocs}"; Flags: nowait postinstall skipifsilent
