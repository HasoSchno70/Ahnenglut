<img src="sinnbilder/ahnenglut.png" width="150" align="right" alt="Das Symbol: ein Baum mit Glut im Geäst">

# Ahnenglut

*A genealogy program; its interface and documentation are in German only.*

**Den Stammbaum der Familie aufschreiben, zeichnen lassen und weitergeben.**

[![Neueste Fassung](https://img.shields.io/github/v/release/HasoSchno70/Ahnenglut?label=Fassung&color=c2571a)](https://github.com/HasoSchno70/Ahnenglut/releases/latest)
[![Drachenhauch 2026.62+](https://img.shields.io/badge/Drachenhauch-2026.62%2B-ff8a3d)](https://github.com/HasoSchno70/Drachenhauch/releases/latest)
![GTK 3](https://img.shields.io/badge/GTK-3-4a90d9)
![Lizenz: MIT oder Apache-2.0](https://img.shields.io/badge/Lizenz-MIT%20oder%20Apache--2.0-green)

![Vier Generationen als Sanduhr](docs/bilder/sanduhr.png)

Ahnenglut hält fest, wer zur Familie gehört, woher man es weiß und was noch zu
suchen ist. Gespeichert wird in GEDCOM, dem Format, das die Programme der
Ahnenforschung austauschen. Der Name kommt von der Glut, die von Generation zu
Generation weitergegeben wird.

Geschrieben von **Hans Schnorrenberger** in
[Drachenhauch](https://github.com/HasoSchno70/Drachenhauch), einem modernen
BASIC, und gestaltet wie das Schreibprogramm
[Rauchzeichen](https://github.com/HasoSchno70/Rauchzeichen).

## Bilder

| | |
|---|---|
| **Ahnenfächer**<br>![Fächer](docs/bilder/faecher.png) | **Wer wann lebte**<br>![Zeitleiste](docs/bilder/zeitleiste.png) |
| **Lebenswege auf der Landkarte**<br>![Landkarte](docs/bilder/karte.png) | **Die Familie als Chronik zum Drucken**<br>![Chronik](docs/bilder/chronik.png) |
| **Als Website zum Weitergeben**<br>![Website](docs/bilder/website.png) | **Bei Nacht**<br>![Nacht](docs/bilder/nacht.png) |

Die Familie Brenner auf den Bildern ist erfunden und liegt als
[Beispiel](beispiel/familie-brenner.ged) bei. Das Kartenbild stammt von
[OpenStreetMap](https://www.openstreetmap.org/copyright)
(© OpenStreetMap-Mitwirkende).

## Was es kann

- **Zeichnen:** Ahnen, Nachfahren, beides als Sanduhr, Fächer und Zeitleiste.
  Ein Klick auf einen leeren Kasten legt den fehlenden Elternteil an.
- **Eintragen:** Daten, wie man sie sagt (`um 1850`, `vor 1945`), dazu Berufe,
  Paten, Zeugen, Quellen, Fotos und Urkunden. Auf Gruppenbildern bekommt jedes
  Gesicht seinen Namen.
- **Belegen:** zu jeder Angabe die Quelle; Kirchenbücher, Standesämter und
  Familienpapiere stehen geordnet beisammen, mit Scans und allen Fundstellen.
- **Prüfen:** was nicht stimmen kann, wer doppelt steht, was noch zu suchen ist
  und wo es stehen könnte.
- **Alte Quellen lesen:** Kirchenbuch-Daten wie „Dominica Laetare 1765“
  umrechnen, alte Berufe und lateinische Wörter nachschlagen.
- **Zusammenführen:** den Stammbaum eines Verwandten dazuholen, ohne dass
  jemand doppelt bleibt oder etwas verloren geht.
- **Weitergeben:** Berichte, Familienchronik, Ortsfamilienbuch und Poster als
  Druck oder PDF, die Berichte auch als Word-Datei, der ganze Stammbaum als
  Website. Wer vermutlich noch lebt, steht dort nur mit Namen.

Gesichert wird von selbst, `Strg+Z` nimmt bis zu 100 Schritte zurück. Die
Komplettsicherung packt Stammbaum, Bilder und Dokumente in eine Datei für den
Stick und holt sie auf jedem Rechner zurück. Ins Netz geht Ahnenglut für die
Karte erst, wenn man es erlaubt, und dann nie mit Namen von Personen.

Wie alles geht, zeigt das **[Handbuch mit Bildern](docs/handbuch.md)**. Im
Programm öffnet `F1` es beim Kapitel der Seite, die gerade zu sehen ist.

## Loslegen

**Unter Windows** `Ahnenglut-Setup-<Fassung>.exe` von der
[Release-Seite](https://github.com/HasoSchno70/Ahnenglut/releases/latest)
nehmen; mehr braucht es nicht. Die Beispielfamilie öffnet man im Menü.

**Aus dem Quelltext** braucht es
[Drachenhauch 2026.62 oder neuer](https://github.com/HasoSchno70/Drachenhauch/releases/latest)
und GTK 3 (unter Windows bringen es Inkscape oder GIMP mit):

```
git clone https://github.com/HasoSchno70/Ahnenglut
cd Ahnenglut
dhrt paket hole
dhrt run main.dh -- beispiel/familie-brenner.ged
```

Benutzt und geprüft wird Ahnenglut unter Windows.

## Die wichtigsten Tasten

| Taste | |
|---|---|
| Klick, Doppelklick | Person wählen, Baum um sie herum stellen |
| Pfeiltasten | zu Eltern, Kindern und Geschwistern |
| `F1` | das Handbuch |
| `F2` `F3` `F4` | Landkarte, Zeitleiste, Fächer |
| `F10` `F11` `F12` | Quellen, Orte, Prüfen |
| `Strg+D` `Strg+T` | Doppelte, Forschungsliste |
| `Strg+P` `Strg+E` | drucken, Baum als Bild oder PDF |

## Mitentwickeln

```
dhrt test tests/pruef
```

Die Prüfungen rechnen alles Wesentliche ohne Fenster nach und bedienen danach
das ganze Programm an einer Kopie der Beispielfamilie. Wie der Installer
entsteht und was die Probeläufe tun, steht in der
[Technik](docs/technik.md#der-installer-für-windows).

## Lizenz

Wahlweise [MIT](LICENSE-MIT) oder [Apache 2.0](LICENSE-APACHE).
