; Inno-Setup-Skript fuer Ahnenglut; installer\bauen.dh ruft es auf:
;   ISCC.exe /DFassung=1.12 /DStufe=<fertiger Programmordner> ahnenglut.iss
;
; Fuer den angemeldeten Nutzer oder fuer alle (der Installer fragt), samt
; Startmenue und der Beispielfamilie. GEDCOM-Dateien (.ged) nimmt Ahnenglut
; einem anderen Programm nur auf Wunsch weg; sonst steht es dort unter
; "Oeffnen mit". Stammbaeume, Bilder und Einstellungen des Nutzers bleiben
; beim Entfernen liegen.

#ifndef Fassung
  #error Fassung fehlt -- ueber installer\bauen.dh bauen
#endif

[Setup]
AppId={{CB0001AE-702C-42F0-ADD5-2D30DD1981E5}
AppName=Ahnenglut
AppVersion={#Fassung}
AppVerName=Ahnenglut {#Fassung}
AppPublisher=Hans Schnorrenberger
AppPublisherURL=https://github.com/HasoSchno70/Ahnenglut
AppSupportURL=https://github.com/HasoSchno70/Ahnenglut/issues
VersionInfoVersion={#Fassung}
DefaultDirName={autopf}\Ahnenglut
DisableProgramGroupPage=yes
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
SetupIconFile=ahnenglut.ico
UninstallDisplayIcon={app}\Ahnenglut.exe
ChangesAssociations=yes

[Languages]
Name: "de"; MessagesFile: "compiler:Languages\German.isl"
Name: "en"; MessagesFile: "compiler:Default.isl"

[CustomMessages]
de.Forschen=Ahnenforschung: Stammbaum, Quellen, Bilder, Berichte
en.Forschen=Family history: tree, sources, pictures, reports
de.Datei=GEDCOM-Stammbaum
en.Datei=GEDCOM family tree
de.Verknuepfen=GEDCOM-Dateien (.ged) immer mit Ahnenglut öffnen
en.Verknuepfen=Always open GEDCOM files (.ged) with Ahnenglut

[Tasks]
Name: "desktop"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "ged"; Description: "{cm:Verknuepfen}"; Flags: unchecked

[InstallDelete]
; Beim Erneuern: keine Reste eines frueheren GTK neben dem neuen
Type: filesandordirs; Name: "{app}\gtk3"

[Files]
Source: "{#Stufe}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Ahnenglut"; Filename: "{app}\Ahnenglut.exe"; Comment: "{cm:Forschen}"; WorkingDir: "{userdocs}"
Name: "{autodesktop}\Ahnenglut"; Filename: "{app}\Ahnenglut.exe"; Comment: "{cm:Forschen}"; WorkingDir: "{userdocs}"; Tasks: desktop

[Registry]
Root: HKA; Subkey: "Software\Classes\.ged"; ValueType: string; ValueName: ""; ValueData: "Ahnenglut.GEDCOM"; Flags: uninsdeletevalue uninsdeletekeyifempty; Tasks: ged
Root: HKA; Subkey: "Software\Classes\.ged\OpenWithProgids"; ValueType: string; ValueName: "Ahnenglut.GEDCOM"; ValueData: ""; Flags: uninsdeletevalue
Root: HKA; Subkey: "Software\Classes\Ahnenglut.GEDCOM"; ValueType: string; ValueName: ""; ValueData: "{cm:Datei}"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Ahnenglut.GEDCOM\DefaultIcon"; ValueType: string; ValueName: ""; ValueData: "{app}\Ahnenglut.exe,0"
Root: HKA; Subkey: "Software\Classes\Ahnenglut.GEDCOM\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Ahnenglut.exe"" ""%1"""
Root: HKA; Subkey: "Software\Classes\Applications\Ahnenglut.exe"; ValueType: string; ValueName: "FriendlyAppName"; ValueData: "Ahnenglut"; Flags: uninsdeletekey
Root: HKA; Subkey: "Software\Classes\Applications\Ahnenglut.exe\shell\open\command"; ValueType: string; ValueName: ""; ValueData: """{app}\Ahnenglut.exe"" ""%1"""
Root: HKA; Subkey: "Software\Classes\Applications\Ahnenglut.exe\SupportedTypes"; ValueType: string; ValueName: ".ged"; ValueData: ""

[Run]
Filename: "{app}\Ahnenglut.exe"; Description: "{cm:LaunchProgram,Ahnenglut}"; Flags: nowait postinstall skipifsilent
