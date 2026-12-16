# Prueft einen fertigen Installer: still in einen eigenen Ordner installieren,
# das Programm ohne fremdes GTK im Suchweg starten, alles wieder entfernen.
#
#     installer/probe.ps1 -Setup installer\output\Ahnenglut-Setup-1.0.exe
#
# -OpenGL ORDNER: ein Rechner ohne OpenGL (der Laeufer von GitHub) leiht sich
# fuer die Selbstprobe Mesas opengl32.dll samt allem, was sie braucht
# (installer/mesa_leihen.dh legt das in ORDNER), neben das Programm; vor der
# Pruefung der Herkunft ist alles wieder weg. -OpenGLSuchweg ORDNER kommt fuer
# die Selbstprobe in den Suchweg (was Mesa erst zur Laufzeit nachlaedt), und
# GALLIUM_DRIVER=llvmpipe legt Mesa auf den Treiber in Software fest.
param([Parameter(Mandatory)][string]$Setup, [string]$OpenGL = '', [string]$OpenGLSuchweg = '')
$ErrorActionPreference = 'Stop'
$name = 'ahnenglut-probe-' + [IO.Path]::GetRandomFileName()
$ort = Join-Path ([IO.Path]::GetTempPath()) $name
$ziel = "$ort\programm"
New-Item -ItemType Directory $ort | Out-Null

function Starten([string[]]$argumente, [string]$suchweg = '') {
    $i = New-Object Diagnostics.ProcessStartInfo "$ziel\Ahnenglut.exe"
    $i.Arguments = $argumente -join ' '
    $i.UseShellExecute = $false
    $i.RedirectStandardOutput = $true
    $i.StandardOutputEncoding = [Text.Encoding]::UTF8
    $i.WorkingDirectory = $ort
    $i.EnvironmentVariables['PATH'] = "$env:SystemRoot\System32;$env:SystemRoot" + $(if ($suchweg) { ";$suchweg" } else { '' })
    if ($suchweg) { $i.EnvironmentVariables['GALLIUM_DRIVER'] = 'llvmpipe' }
    $i.EnvironmentVariables['AHNENGLUT_HINTEN'] = '1'
    $i.EnvironmentVariables['AHNENGLUT_RUHE_MS'] = '200'
    $i.EnvironmentVariables['AHNENGLUT_DATEN'] = "$ort\daten"
    $i.EnvironmentVariables.Remove('DHRT_GTK_PATH')
    return [Diagnostics.Process]::Start($i)
}

$p = Start-Process (Resolve-Path $Setup) -ArgumentList '/VERYSILENT', '/CURRENTUSER', '/SUPPRESSMSGBOXES', '/NORESTART', "/DIR=`"$ziel`"" -PassThru -Wait
if ($p.ExitCode -ne 0) { throw "Der Installer endet mit $($p.ExitCode)" }
try {
    # 1. Die Selbstprobe an der mitgelieferten Beispielfamilie: klickt sich
    #    durch Baum, Karte, Berichte, Website, Bilder und Gesichter und endet
    if (-not (Test-Path "$ziel\beispiel\familie-brenner.ged")) { throw 'Die Beispielfamilie fehlt' }
    $geliehen = @()
    if ($OpenGL) {
        if (-not (Test-Path "$OpenGL\opengl32.dll")) { throw "In $OpenGL liegt keine opengl32.dll" }
        $geliehen = Get-ChildItem "$OpenGL\*.dll" | Where-Object { -not (Test-Path "$ziel\$($_.Name)") }
        $geliehen | Copy-Item -Destination $ziel
        "Geliehen fuer die Selbstprobe: $($geliehen.Count) Dateien"
    }
    $p = Starten @('--probe', "`"$ziel\beispiel\familie-brenner.ged`"") $OpenGLSuchweg
    $aus = $p.StandardOutput.ReadToEnd()
    $p.WaitForExit()
    $geliehen | ForEach-Object { Remove-Item "$ziel\$($_.Name)" }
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
