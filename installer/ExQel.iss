; Установщик ExQel. По умолчанию ставит для себя без прав администратора; в начале можно выбрать «для всех».
[Setup]
AppId={{6B0E9C54-3F5A-4E0B-9C1D-7A2E4D8F1B36}
AppName=ExQel
AppVersion=0.2.0
AppPublisher=qviqliq
AppPublisherURL=https://github.com/qviqliq/ExQel
AppUpdatesURL=https://github.com/qviqliq/ExQel/releases
DefaultDirName={autopf}\ExQel
DefaultGroupName=ExQel
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
DisableWelcomePage=no
DisableDirPage=no
ShowLanguageDialog=auto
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
Name: "desktopicon"; Description: "Ярлык на рабочем столе"; GroupDescription: "Ярлыки:"; Languages: ru
Name: "desktopicon"; Description: "Desktop shortcut"; GroupDescription: "Shortcuts:"; Languages: en
Name: "startmenu"; Description: "Ярлыки в меню «Пуск»"; GroupDescription: "Ярлыки:"; Languages: ru
Name: "startmenu"; Description: "Start menu shortcuts"; GroupDescription: "Shortcuts:"; Languages: en
Name: "assoc"; Description: "Открывать файлы .exqel в ExQel"; GroupDescription: "Файлы:"; Languages: ru
Name: "assoc"; Description: "Open .exqel files with ExQel"; GroupDescription: "Files:"; Languages: en
Name: "openwith"; Description: "Добавить ExQel в «Открыть с помощью» для файлов Excel, CSV и других таблиц"; GroupDescription: "Файлы:"; Languages: ru
Name: "openwith"; Description: "Add ExQel to ""Open with"" for Excel, CSV and other table files"; GroupDescription: "Files:"; Languages: en

[Files]
Source: "..\dist\ExQel.exe"; DestDir: "{app}"; Flags: ignoreversion
Source: "..\dist\vcruntime140*.dll"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
; Программа создаёт свою таблицу в рабочей папке, поэтому ярлыки открываются в «Документах» того, кто их запустил.
Name: "{group}\ExQel"; Filename: "{app}\ExQel.exe"; WorkingDir: "%USERPROFILE%\Documents"; Tasks: startmenu
Name: "{group}\{cm:UninstallProgram,ExQel}"; Filename: "{uninstallexe}"; Tasks: startmenu
Name: "{autodesktop}\ExQel"; Filename: "{app}\ExQel.exe"; WorkingDir: "%USERPROFILE%\Documents"; Tasks: desktopicon

[Registry]
Root: HKA; Subkey: "Software\Classes\.exqel"; ValueType: string; ValueData: "ExQel.Book"; Flags: uninsdeletevalue; Tasks: assoc
Root: HKA; Subkey: "Software\Classes\ExQel.Book"; ValueType: string; ValueData: "Таблица ExQel"; Flags: uninsdeletekey; Tasks: assoc openwith
Root: HKA; Subkey: "Software\Classes\ExQel.Book\DefaultIcon"; ValueType: string; ValueData: "{app}\ExQel.exe,0"; Tasks: assoc openwith
Root: HKA; Subkey: "Software\Classes\ExQel.Book\shell\open\command"; ValueType: string; ValueData: """{app}\ExQel.exe"" ""%1"""; Tasks: assoc openwith
; ExQel появляется в «Открыть с помощью» для всех типов, которые читает; программу по умолчанию не меняет.
Root: HKA; Subkey: "Software\Classes\.xlsx\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xlsm\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xltx\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xltm\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xlam\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xlsb\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xls\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xlt\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xla\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xlw\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xlr\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xlm\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.ods\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.xml\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.htm\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.html\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.mht\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.mhtml\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.slk\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.csv\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.txt\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.prn\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.dif\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith
Root: HKA; Subkey: "Software\Classes\.dbf\OpenWithProgids"; ValueType: string; ValueName: "ExQel.Book"; ValueData: ""; Flags: uninsdeletevalue; Tasks: openwith

[Run]
Filename: "{app}\ExQel.exe"; Description: "{cm:LaunchProgram,ExQel}"; WorkingDir: "{userdocs}"; Flags: nowait postinstall skipifsilent
