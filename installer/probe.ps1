# Prueft einen fertigen Installer: still in einen eigenen Ordner installieren,
# das Programm ohne fremdes GTK im Suchweg starten, alles wieder entfernen.
#
#     installer/probe.ps1 -Setup installer\output\Ahnenglut-Setup-1.11.exe
#
# Die Selbstprobe ist die kurze (--probe-start, wie bei Rauchzeichen): sie
# endet vor dem ersten Bericht, dessen Seiten OpenGL brauchen -- das hat der
# Laeufer von GitHub nicht. Die ganze Probe laeuft in tests/pruef.
param([Parameter(Mandatory)][string]$Setup)
$ErrorActionPreference = 'Stop'
$name = 'ahnenglut-probe-' + [IO.Path]::GetRandomFileName()
$ort = Join-Path ([IO.Path]::GetTempPath()) $name
$ziel = "$ort\programm"
New-Item -ItemType Directory $ort | Out-Null

function Starten([string[]]$argumente) {
    $i = New-Object Diagnostics.ProcessStartInfo "$ziel\Ahnenglut.exe"
    $i.Arguments = $argumente -join ' '
    $i.UseShellExecute = $false
    $i.RedirectStandardOutput = $true
    $i.StandardOutputEncoding = [Text.Encoding]::UTF8
    $i.WorkingDirectory = $ort
    $i.EnvironmentVariables['PATH'] = "$env:SystemRoot\System32;$env:SystemRoot"
    $i.EnvironmentVariables['AHNENGLUT_HINTEN'] = '1'
    $i.EnvironmentVariables['AHNENGLUT_RUHE_MS'] = '200'
    $i.EnvironmentVariables['AHNENGLUT_DATEN'] = "$ort\daten"
    $i.EnvironmentVariables.Remove('DHRT_GTK_PATH')
    return [Diagnostics.Process]::Start($i)
}

$p = Start-Process (Resolve-Path $Setup) -ArgumentList '/VERYSILENT', '/CURRENTUSER', '/SUPPRESSMSGBOXES', '/NORESTART', "/DIR=`"$ziel`"" -PassThru -Wait
if ($p.ExitCode -ne 0) { throw "Der Installer endet mit $($p.ExitCode)" }
try {
    # 1. Die Selbstprobe an der mitgelieferten Beispielfamilie: Baum in allen
    #    Arten, Karte, Bearbeiten, Suchen, als Bild sichern, Sichern, Bilder,
    #    Quellen -- und endet
    if (-not (Test-Path "$ziel\beispiel\familie-brenner.ged")) { throw 'Die Beispielfamilie fehlt' }
    if (-not (Test-Path "$ziel\sinnbilder\hicolor\scalable\actions\ahnen-ehe-symbolic.svg")) { throw 'Die eigenen Sinnbilder fehlen' }
    if (-not (Test-Path "$ziel\docs\bilder\uebersicht.png")) { throw 'Die Bilder des Handbuchs fehlen' }
    if (-not (Test-Path "$ziel\vorspann\ahnenglut.mp4") -or -not (Test-Path "$ziel\vorspann\ahnenglut.mp3")) { throw 'Der Vorspann fehlt' }
    $p = Starten @('--probe-start', "`"$ziel\beispiel\familie-brenner.ged`"")
    $aus = $p.StandardOutput.ReadToEnd()
    $p.WaitForExit()
    if ($p.ExitCode -ne 0 -or $aus -notmatch '(?m)^probe: ende') {
        $zuletzt = ($aus.TrimEnd() -split "`n" | Select-Object -Last 8) -join "`n"
        throw "Die Selbstprobe scheitert ($($p.ExitCode)), zuletzt:`n$zuletzt"
    }
    "Selbstprobe: $(($aus -split "`n").Count) Zeilen"

    # 2. Woher kommt GTK, und sind die Sinnbilder da? Der Bildlader fuer SVG
    #    wird nur geladen, wenn GTK welche gefunden hat.
    $p = Starten @()
    Start-Sleep 8
    $p.Refresh()
    if ($p.HasExited) { throw "Das Programm endet von selbst ($($p.ExitCode))" }
    $teile = $p.Modules | ForEach-Object FileName
    $p.Kill()
    # Bibliotheken von anderswo (ein GTK aus Inkscape, GIMP, MSYS2); was ein
    # Virenschutz in jeden Prozess haengt, heisst nicht lib*
    $fremd = $teile | Where-Object { $_ -notlike "$env:SystemRoot\*" -and $_ -notlike "*\$name\programm\*" -and ((Split-Path $_ -Leaf) -like 'lib*' -or (Split-Path $_ -Leaf) -like 'gtk*') }
    if (-not ($teile -like '*\gtk3\bin\libgtk-3-0.dll')) { throw 'GTK ist nicht das mitgelieferte' }
    if (-not ($teile -like '*loaders*svg*')) { throw 'Der Bildlader fuer SVG ist nicht geladen -- die Sinnbilder fehlen' }
    if ($fremd) { throw "Fremde Teile geladen: $($fremd -join ', ')" }
    "GTK und Sinnbilder: aus dem Programmordner"
} finally {
    $p = Start-Process "$ziel\unins000.exe" -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -PassThru -Wait
    Start-Sleep 3
}
if (Test-Path $ziel) { throw "Nach dem Entfernen ist $ziel noch da" }
'Entfernt: ja'
