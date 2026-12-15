# Ahnenglut

Ein **Programm für die Ahnenforschung in Drachenhauch** mit GTK 3: Personen
und Familien eintragen, den Stammbaum zeichnen lassen, als Bild oder PDF
sichern. Der Name kommt von der Glut, die von Generation zu Generation
weitergegeben wird.

Geschrieben in [Drachenhauch](https://github.com/HasoSchno70/Drachenhauch),
einem modernen BASIC; die Oberfläche kommt aus dem Modul `gtk`. Gestaltet wie
das Schreibprogramm [Rauchzeichen](https://github.com/HasoSchno70/Rauchzeichen).

![Ahnenglut bei Tag](screenshot.png)

## Die Oberfläche

Ganz links stehen die **Bereiche**, jeder in seiner Farbe: die drei Arten des
Baums (*Ahnen*, *Nachfahren*, *Sanduhr*), die Liste der *Personen* und die
Karte der gewählten *Person*. Unten schaltet *Nacht* auf dunkel.

- **Der Baum** auf dem Tisch in der Mitte: als Ahnentafel (die Vorfahren, nach
  Kekulé nummeriert), als Nachfahrentafel (Kinder, Enkel, mit allen Ehen) oder
  als Sanduhr (beides). Stehend oder liegend, Generationen einstellbar.
  Klick wählt eine Person, Doppelklick stellt den Baum um sie, Ziehen
  verschiebt, das Mausrad zoomt; die Pfeiltasten gehen zu Eltern, Kindern und
  Geschwistern.
- **Fehlt ein Elternteil**, steht ein gestrichelter Kasten da: ein Klick
  darauf legt Vater oder Mutter an.
- **Die Karte** rechts: Namen, Geschlecht, Geburt, Taufe, Tod, Begräbnis (je
  Datum und Ort), Beruf, Notiz, darunter die Familie mit Eltern,
  Geschwistern, jeder Ehe samt Heirat und Kindern. `+` legt eine neue Person
  an, `–` löst eine Verbindung (die Person bleibt).
- **Vorhandene …** neben jedem `+` verbindet eine Person, die schon im
  Stammbaum steht – etwa wenn zwei Zweige zusammenlaufen. Zur Wahl steht nur,
  wer passen kann: kein Nachfahre als Vater, kein Vorfahr als Kind, niemand,
  der nach dem eigenen Kind geboren ist; wem die Jahre passen, steht oben.
  Hat das Kind schon eine Mutter, kommt der Vater zu ihr dazu; gibt es das
  Paar schon, kommt das Kind in dessen Familie, statt eine zweite anzulegen.
- Oben auf der Karte steht, wie die Person mit der
  **Stammperson** verwandt ist: „Ururgroßvater von Lena Brenner“,
  „Cousine 2. Grades“, „Schwiegersohn“ …
- **Daten** tippt man, wie man sie sagt: `12.3.1850`, `März 1850`, `um 1850`,
  `vor 1945`, `zwischen 1850 und 1855`, `1850-1855`, `10.3.1700 (jul.)`. Was
  Ahnenglut nicht versteht, bleibt als Text stehen und wird rot markiert.
- **Die Liste** links sucht in Namen und Jahren (`brenner 18`).

## Dateien

Gespeichert wird in **GEDCOM 5.5.1** (UTF-8), dem Format, das jedes Programm
der Ahnenforschung liest und schreibt. Ahnenglut liest auch ANSEL und
Windows-1252, und was es selbst nicht bearbeitet (Quellen, Bilder, eigene
Felder anderer Programme), schreibt es unverändert zurück.

- Gesichert wird **von selbst**, kurz nachdem man aufgehört hat zu tippen.
  Vor dem ersten Schreiben in eine Datei bleibt ihre alte Fassung als
  Sicherung im Datenordner (die letzten 20 je Datei).
- Ohne eigene Datei arbeitet man im **Entwurf**; *Speichern unter* macht eine
  daraus.
- **Baum als Bild oder PDF** (`Strg+E`): PDF zum Drucken, PNG, oder SVG.
- Im Menü liegt eine **Beispielfamilie** zum Ausprobieren – die Familie
  Brenner aus Thüringen, vollständig erfunden.

## Starten

```
dhrt paket hole
dhrt run main.dh
dhrt run main.dh -- meine-familie.ged
```

`dhrt paket hole` holt das Modul `gtk` nach `pakete/`. GTK 3 selbst bringt
unter Windows zum Beispiel Inkscape oder GIMP mit; Ahnenglut sucht dort.

## Prüfungen

```
dhrt test tests/pruef
```

Die Rechenkerne (Daten, GEDCOM, Verwandtschaft, Verbinden, Lage des Baums,
Farben) sind
ohne Fenster prüfbar; `dhrt run main.dh -- --probe beispiel/familie-brenner.ged`
bedient das Programm selbst an einer Kopie der Datei und schreibt mit, was es
sieht.

## Lizenz

MIT oder Apache-2.0, nach Wahl.
