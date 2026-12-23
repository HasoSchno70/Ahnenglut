# Ahnenglut – die Technik

*[Zurück zur Übersicht](../README.md) · [Das Handbuch](handbuch.md)*

Für alle, die in die Datei schauen, aus dem Quelltext starten oder am Programm
mitarbeiten wollen. Zum Forschen braucht es nichts davon.

## Das Dateiformat

Gespeichert wird in **GEDCOM 5.5.1** (UTF-8), dem Format, das jedes Programm
der Ahnenforschung liest und schreibt. Ahnenglut liest auch ANSEL,
Windows-1252, UTF-16 und den alten Zeichensatz von DOS, und was es selbst
nicht bearbeitet (Archive, Bilder an Ereignissen, eigene Felder anderer Programme), schreibt es unverändert
zurück. Bilder und Dokumente sind eigene Datensätze (`0 @M1@ OBJE` mit
`1 FILE`), Personen und Quellen nennen sie (`1 OBJE @M1@`, das Bild für den
Baum mit `2 _PRIM Y`). Die Datei steht relativ zum Ordner des Stammbaums,
wenn sie darin liegt – so zieht ein Ordner samt Bildern um; *Speichern
unter* in einen anderen Ordner passt die Pfade an. Quellen stehen
als eigene Datensätze (`0 @S1@ SOUR`) mit Belegen an den Ereignissen
(`2 SOUR @S1@` / `3 PAGE`), der Name aus der Ehe als zweiter `NAME` mit
`TYPE married`; gelesen wird auch `_MARNM`. Die Lage eines Ortes steht, wie
der Standard es will, unter jedem `PLAC` (`3 MAP` / `4 LATI N50.9489` /
`4 LONG E10.7018`).

Was Ahnenglut darüber hinaus festhält, steht in Feldern, die andere Programme
überlesen oder kennen:

| In der Datei | Was es heißt |
|---|---|
| `ASSO` mit `RELA` am Ereignis | Paten und Trauzeugen |
| `_CROP` beim Verweis auf ein Bild | der Rahmen um ein Gesicht (wie `CROP` in GEDCOM 7) |
| `1 _TODO`, `2 PLAC`, `2 STAT DONE` | eine Aufgabe der Forschungsliste, ihr Ort, erledigt |
| `1 _AG_GEPRUEFT` | ein Befund mit *Stimmt so* |
| `1 _AG_VERSCHIEDEN` | zwei Personen sind verschiedene Menschen |
| `1 DEAT Y` | verstorben, ohne bekanntes Datum |
| `1 RESN privacy` | immer schützen |
| `INT 17 MAR 1765 (Laetare 1765)` | ein Datum aus dem Kirchenbuch, mit seinem Wortlaut |

## Das Handbuch

Geschrieben ist es in `docs/handbuch.md`. `F1` macht daraus eine Seite für den
Browser (`kern/handbuch.dh`) und legt sie in den Datenordner; der Installer
nimmt Text und Bilder mit.

## Starten

```
dhrt paket hole
dhrt run main.dh
dhrt run main.dh -- meine-familie.ged
```

`dhrt paket hole` holt das Modul `gtk` nach `pakete/` (gebraucht wird
`modul-gtk-14` oder neuer). GTK 3 selbst bringt
unter Windows zum Beispiel Inkscape oder GIMP mit; Ahnenglut sucht dort.

## Der Installer für Windows

Wer nur forschen will, nimmt den Installer: `Ahnenglut-Setup-<Fassung>.exe`
bei den Releases. Dafür braucht es weder Drachenhauch noch GTK. Er installiert
für den angemeldeten Benutzer oder für alle und legt einen Eintrag im
Startmenü an. Neben das Programm kommt die Beispielfamilie (*Menü → Die
Beispielfamilie öffnen*). GEDCOM-Dateien (`.ged`) öffnet Ahnenglut per
Doppelklick nur, wenn man das beim Installieren ankreuzt; sonst steht es dort
unter „Öffnen mit“, und das bisherige Programm bleibt. Beim Entfernen bleiben
Stammbäume, Bilder und Einstellungen liegen.

Selbst bauen:

```
dhrt run installer/bauen.dh
```

baut daraus `installer/output/Ahnenglut-Setup-<Fassung>.exe` (die Fassung steht
in `kern/gedcom.dh`). Gebraucht werden Inno Setup 6, das Modul `gtk` und GTK 3
von MSYS2 (`mingw-w64-ucrt-x86_64-gtk3`, `-librsvg` und
`-webp-pixbuf-loader`; ein anderer Ort mit `--gtk`). Mitgenommen werden die
Bildlader für SVG, PNG, JPEG, GIF, BMP, TIFF, ICO und WebP, die Bildarten
alter Fotos und Scans. Mit `--zum-probieren` geht auch das GTK von Inkscape
(ohne WebP). So ein Installer ist nur für den eigenen Rechner: Inkscape
liefert die Lizenztexte nicht mit, die zum Weitergeben dazugehören.

Auf GitHub macht das der Workflow *Installer*, von Hand oder für ein Tag
`v<Fassung>` samt Release-Entwurf. `installer/probe.ps1` installiert das
Ergebnis. Dann lässt es die kurze Selbstprobe (`--probe-start`) an der
mitgelieferten Beispielfamilie laufen, startet das Programm ohne fremdes GTK
im Suchweg und entfernt es wieder. Die kurze Probe endet vor dem ersten
Bericht: dessen Seiten brauchen OpenGL, und das hat der Rechner von GitHub
nicht. Das Symbol, ein Baum mit Glut im Geäst, baut `installer/symbol.dh` aus
`installer/symbol/`: aus dem Bild `baum.png` für die großen Größen und aus der
einfacheren Zeichnung `klein.svg` für die kleinen.

## Der Vorspann

`vorspann/ahnenglut.mp4` (nur das Bild) und `.mp3` (der Ton) spielt ein zweiter
Prozess, `Ahnenglut --vorspann` (`ansicht/vorspann.dh`), während der erste GTK und
den Stammbaum lädt. So kostet er keine Ladezeit, und wo es kein OpenGL gibt,
startet Ahnenglut ohne ihn. Er läuft nicht, wenn eine Datei geöffnet wird, bei
den Proben und mit `AHNENGLUT_HINTEN=1`. Ein anderer Film braucht H.264 in MP4;
seinen Ton spielt die Laufzeit nicht aus dem Film, darum die eigene Datei.

## Prüfungen

```
dhrt test tests/pruef
```

Die Rechenkerne (Daten, Kalender, Kirchenjahr, Lexikon, Suchadressen, GEDCOM, Ereignisse, Prüfen, Dubletten, Lebende, Forschung, Statistik, Gedenktage, Zusammenführen, Ortsfamilienbuch, Gesichter, Fächer, Zeitleiste, Poster, Website, Karte, Familienchronik, Word, Handbuch, Rückgängig, Verwandtschaft, Verbinden, Quellen, Orte,
Bilder, Lage des Baums, Berichte und ihr Satz, Farben, was der Installer von GTK mitnimmt) sind
ohne Fenster prüfbar; `dhrt run main.dh -- --probe beispiel/familie-brenner.ged`
bedient das Programm selbst an einer Kopie der Datei und schreibt mit, was es
sieht; `--probe-start` tut dasselbe kurz, bis vor den ersten Bericht.

`dhrt run main.dh -- --bilder ORDNER beispiel/familie-brenner.ged` macht die
Bilder für README und Handbuch, an einer Kopie der Datei. Vorher
`AHNENGLUT_DATEN` auf einen leeren Ordner setzen, sonst gelten die eigenen
Einstellungen; für das Kartenbild steht dort in `einstellungen.ini` unter
`[karte]` die Zeile `netz=ja`.

## Lizenz

MIT oder Apache-2.0, nach Wahl.
