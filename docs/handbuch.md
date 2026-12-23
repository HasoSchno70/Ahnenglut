# Ahnenglut – das Handbuch

*[Zurück zur Übersicht](../README.md)*

Ein **Programm für die Ahnenforschung in Drachenhauch** mit GTK 3: Personen
und Familien eintragen, den Stammbaum zeichnen lassen, als Bild oder PDF
sichern. Der Name kommt von der Glut, die von Generation zu Generation
weitergegeben wird.

Geschrieben von **Hans Schnorrenberger**, in
[Drachenhauch](https://github.com/HasoSchno70/Drachenhauch),
einem modernen BASIC; die Oberfläche kommt aus dem Modul `gtk`. Gestaltet wie
das Schreibprogramm [Rauchzeichen](https://github.com/HasoSchno70/Rauchzeichen).

![Ahnenglut bei Tag](bilder/fenster.png)

## Die Oberfläche

Ganz links stehen die **Bereiche**, jeder in seiner Farbe: die fünf Arten des
Baums (*Ahnen*, *Nachfahren*, *Sanduhr*, *Fächer*, *Zeitleiste*), die Liste der *Personen* und die
Karte der gewählten *Person*, jeder Abschnitt zum Eintragen in seiner Farbe. Unten schaltet *Nacht* auf dunkel.

- **Der Baum** auf dem Tisch in der Mitte: als Ahnentafel (die Vorfahren, nach
  Kekulé nummeriert), als Nachfahrentafel (Kinder, Enkel, mit allen Ehen) oder
  als Sanduhr (beides). Stehend oder liegend, Generationen einstellbar.
  Klick wählt eine Person, Doppelklick stellt den Baum um sie, Ziehen
  verschiebt, das Mausrad zoomt; die Pfeiltasten gehen zu Eltern, Kindern und
  Geschwistern.
- **Der Ahnenfächer** (`F4`): die Vorfahren als Ringe um die Person – die
  Eltern im ersten, die Großeltern im zweiten Ring, links die Seite des
  Vaters, rechts die der Mutter. Die vier Linien der Großeltern haben je eine
  Farbe; außen wird die Schrift gedreht und läuft zur Mitte hin. Als
  Halbkreis, Dreiviertel- oder Vollkreis; Klick, Doppelklick und das Sichern
  als Bild gehen wie im Baum, ein leeres Stück legt den fehlenden Elternteil
  an.
- **Die Zeitleiste** (`F3`): jede Person aus dem Baum als Lebenslinie
  über den Jahren, nach der Geburt untereinander – wer wann lebte und wer
  wessen Zeitgenosse war. Darauf die Heirat (Ring), die Kinder (Punkt) und
  die anderen Ereignisse; was Jahre dauerte, wie ein Militärdienst, als
  Band. Dahinter die Zeiten der Geschichte (Kriege, Spanische Grippe,
  Inflation, Teilung), mit *Geschichte* ein- und auszuschalten. Was
  ungenau ist, bleibt sichtbar ungenau: „um 1900“ läuft weich an, ein Tod
  ohne Datum läuft aus, wer vermutlich lebt, reicht bis heute. Fehlt einem
  Verstorbenen die Geburt, wird sie aus den Verwandten geschätzt. Zeigt
  die Maus auf eine Marke, steht dort, was es war; die Pfeiltasten gehen
  von Linie zu Linie. Beim Weitergeben (Bild, Poster) stehen Lebende nicht
  in der Zeit, nur unten mit dem Namen – die Lage ihrer Linie verriete
  sonst die Jahre.
- **Fehlt ein Elternteil**, steht ein gestrichelter Kasten da: ein Klick
  darauf legt Vater oder Mutter an.
- **Die Karte** rechts: Namen, Geschlecht, Geburt, Taufe, Tod, Begräbnis (je
  Datum und Ort), Beruf, Notiz, Quellen, darunter die Familie mit Eltern,
  Geschwistern, jeder Ehe samt Heirat, Scheidung und Kindern (nach der Geburt
  geordnet). `–` löst eine Verbindung (die Person bleibt).
- **Die Knöpfe der Karte** zeigen, was sie tun: gefüllt die Hauptsache
  (*Fertig*, *Angeben*, *In die Mitte*), getönt in der Farbe des Abschnitts
  und mit eigenem Sinnbild, was etwas Neues einträgt (*Kind* – Kinderwagen,
  *Ehe* – Ringe, *Paten* – Taufbecken, *Trauzeugen* – Schreibfeder …),
  umrandet, was daneben noch geht, rot das Löschen.
- **Suchen:** „luttich“ und „luettich“ finden auch „Lüttich“, `Esc` leert
  das Suchfeld. Ein Datum, das es nicht gibt, wird rot und sagt warum („den
  31. Februar gibt es nicht“).
- **Vorhandene …** neben *Kind eintragen*, *Vater eintragen* und den anderen
  Knöpfen der Familie verbindet eine Person, die schon im
  Stammbaum steht – etwa wenn zwei Zweige zusammenlaufen. Zur Wahl steht nur,
  wer passen kann: kein Nachfahre als Vater, kein Vorfahr als Kind, niemand,
  der nach dem eigenen Kind geboren ist; wem die Jahre passen, steht oben.
  Hat das Kind schon eine Mutter, kommt der Vater zu ihr dazu; gibt es das
  Paar schon, kommt das Kind in dessen Familie, statt eine zweite anzulegen.
- **Geburtsname:** Bei einer verheirateten Frau steht unter *Nachname* der
  Name aus der Ehe und unter *geborene* ihr Geburtsname – „Anna Brenner
  geb. Hoffmann“. Die Familie, aus der sie kommt, heißt in der Karte
  „Eltern – Familie Hoffmann“; ein Vater, den man dort einträgt, heißt
  gleich Hoffmann. Gesucht wird unter beiden Namen.
- Oben auf der Karte steht, wie die Person mit der
  **Stammperson** verwandt ist: „Ururgroßvater von Lena Brenner“,
  „Cousine 2. Grades“, „Schwiegersohn“ …
- **Daten** tippt man, wie man sie sagt: `12.3.1850`, `März 1850`, `um 1850`,
  `vor 1945`, `zwischen 1850 und 1855`, `1850-1855`, `10.3.1700 (jul.)`. Was
  Ahnenglut nicht versteht, bleibt als Text stehen und wird rot markiert.
- **Die Liste** links steht nach Buchstaben geordnet; im Kreis das Portrait
  oder die Anfangsbuchstaben in der Farbe des Geschlechts, darunter Geburt,
  Tod und Geburtsname. Sie sucht in Namen und Jahren (`brenner 18`).
- **Weitere Ereignisse, Paten und Zeugen:** unter den Lebensdaten trägt man
  Konfirmation, Wohnorte, Auswanderung, Militärdienst, Religion, Titel und
  mehr ein, mit Datum, Ort und Beschreibung. *Paten* und *Trauzeugen* gehören
  zur Taufe und zur Heirat: wer im Stammbaum steht, wird beim Tippen
  vorgeschlagen und verknüpft, wer nicht, steht mit seinem Namen da, wie im
  Kirchenbuch. In der Karte eines Paten steht umgekehrt, wo er Pate oder
  Zeuge war. Gespeichert wird als `ASSO` mit `RELA` am Ereignis.
- **Bilder und Dokumente**: Fotos, Urkunden, Briefe, Scans an einer Person
  oder Quelle. *Bild oder Dokument* nimmt eine Datei dazu; ein Klick auf die
  Kachel zeigt Titel, Datei und wer das Bild noch hat, dazu *Öffnen*, *Im
  Baum* und Entfernen (die Datei bleibt liegen). Dieselbe Datei bei einer
  zweiten Person wird dasselbe Bild – ein Hochzeitsfoto steht bei beiden.
  Das erste Foto einer Person (oder das gewählte) zeigt der Baum rund im
  Kasten und die Karte oben; *Bilder im Baum* im Menü schaltet das ab. Ist
  eine Datei verschwunden, findet *Datei suchen …* sie wieder.
- **Gesichter auf Fotos**: *Gesichter* bei einem Bild zeigt es groß; mit der
  Maus zieht man einen Rahmen um ein Gesicht und sagt, wer es ist (wer das
  Bild schon hat, steht zuerst zur Wahl). Die Namen stehen auf dem Foto, ein
  Klick wählt einen Rahmen, *Entf* nimmt ihn wieder weg. Ist ein
  Gruppenbild das Bild einer Person im Baum, zeigen Baum, Karte, Berichte
  und Website nur ihr Gesicht; unter dem Bild steht in Chronik und Website
  „von links: …“. In der Datei steht der Rahmen als `_CROP` beim Verweis
  (wie `CROP` in GEDCOM 7), andere Programme lesen das Bild wie bisher.
- **Quellen** (F10): woher man es weiß – Kirchenbuch, Standesamtsregister,
  Urkunde, Brief, Grabstein. In der Karte gibt *Quelle angeben* eine an:
  wofür (Geburt, Taufe, Heirat mit …, die Person im Ganzen), welche (eine
  vorhandene suchen oder einen neuen Titel tippen) und die Stelle darin
  („S. 34, Nr. 12“). Die Seite *Quellen* zeigt jede Quelle mit Titel, wer
  sie führte, wo sie liegt, einer Notiz – und wo sie genannt ist.
- **Orte** (F11): alle Orte mit ihrer Zahl und was dort geschah. *Überall
  ändern* benennt einen Ort an jeder Stelle um; heißt der neue Name schon
  so, sind beide danach einer. Ähnliche Schreibweisen stehen dabei
  („Gotha“, „gotha“, „Gotha, Hauptfriedhof“). Wer in der Karte einen Ort
  tippt, bekommt die passenden, die schon da sind, zum Anklicken. Unter
  *Lage* steht, wo der Ort liegt: Breite und Länge in jeder üblichen
  Schreibweise (`50.9489, 10.7018`, `50°56′56″ N 10°42′6″ O`) oder einfach
  die Adresse einer Karte von OpenStreetMap oder Google Maps einfügen;
  *Im Netz suchen* fragt Nominatim.
- **Karte** (F2): jeder Ort mit Lage als Nadel auf der Landkarte, grün wo
  vor allem geboren und getauft wurde, orange für Heiraten, blau für Tod
  und Begräbnis; die Zahl sagt, wie viele Ereignisse. Nahe Orte stehen als
  eine Nadel, bis man näher kommt. Ein Klick auf eine Nadel zeigt rechts,
  was dort geschah; ein Klick auf ein Ereignis den **Lebensweg** der Person
  als Linie von Ort zu Ort, mit der Strecke. Ziehen schiebt, das Mausrad
  zoomt, oben wählt man alle Orte oder nur die der Familie im Baum.
  *Orte suchen* findet die Lage der Orte, die noch keine haben – es
  versucht den Namen, wie er dasteht, dann ohne Klammern, dann nur den
  ersten Teil („Altenbergen (bei Gotha), Kirchspiel“ → „Altenbergen“).
  Das Kartenbild kommt von [OpenStreetMap](https://www.openstreetmap.org/copyright)
  (© OpenStreetMap-Mitwirkende), die Suche von Nominatim. Ins Netz geht
  Ahnenglut dafür erst, wenn man es einmal erlaubt hat, und dann nur mit
  Ortsnamen und Kartenausschnitten – nie mit Namen von Personen. Geholte
  Kacheln bleiben im Datenordner (`kacheln/`); ohne Netz stehen die Nadeln
  auf leerem Grund.
- **Prüfen** (F12): was nicht stimmen kann – Tod vor der Geburt, Taufe vor
  der Geburt, eine Mutter unter zwölf, ein Kind nach dem Tod der Mutter oder
  mehr als zehn Monate nach dem Tod des Vaters, Heirat vor dem vierzehnten
  Jahr, Geschwister im Abstand von wenigen Monaten – und was auffällt: eine
  Mutter über 48, eine späte Taufe, zwei Geschwister mit demselben Namen,
  jemand ohne Tod, der heute über 105 wäre, jemand, der mit niemandem
  verbunden ist. Ungenaue Angaben („um 1850“ = 1845 bis 1855, „vor 1900“)
  gelten erst als Fehler, wenn sie in keiner Deutung passen; julianische
  Daten werden umgerechnet. Ein Klick zeigt die Person, *Stimmt so* nimmt
  den Befund aus der Liste (gemerkt in der Datei als `1 _AG_GEPRUEFT`).
- **Doppelte Personen** (`Strg+D`): wer zweimal im Stammbaum steht, etwa aus
  zwei Quellen oder zwei zusammengetragenen Dateien. Verglichen werden die
  Namen nach ihrem Klang (Kölner Phonetik: Meier, Meyer und Maier, Brenner
  und Brener), Geburt oder Taufe, Tod, der Geburtsort, die Eltern und die
  Partner; ein anderes Geschlecht, Geburten Jahre auseinander, Eltern und
  Kind oder ein Ehepaar sind nie ein Paar. *Zusammenführen* macht eine
  Person daraus, ohne etwas zu verlieren: Ereignisse, Quellen, Bilder,
  Familien, Paten- und Zeugenstellen kommen zusammen, das genauere Datum und
  der genauere Ort bleiben, Widersprüche stehen danach in der Notiz.
  *Verschiedene Menschen* nimmt ein Paar aus der Liste (gemerkt als
  `1 _AG_VERSCHIEDEN`).
- **Zwei Stammbäume zusammenführen** (*Datei → Einen zweiten Stammbaum
  dazuholen …*): der Stammbaum eines Vetters oder einer Tante kommt zum
  eigenen dazu. Seine Personen, Familien, Quellen, Bilder und Notizen
  bekommen neue Nummern, damit sich nichts in die Quere kommt; eine Quelle
  mit demselben Titel und Verfasser und ein Bild mit derselben Datei sind
  danach nur einmal da, Bildpfade zeigen vom neuen Ort aus weiter auf ihre
  Dateien. Wer in beiden steht und sicher derselbe ist – gleicher Name, viele
  Übereinstimmungen und dazu dieselbe Geburt, Taufe oder derselbe Tod –,
  wird gleich eins; die übrigen Paare zwischen beiden Stammbäumen stehen auf
  der Seite *Doppelte* zum Nachsehen. Ein *Rückgängig* nimmt das ganze
  Dazuholen zurück. Zum Ausprobieren liegt neben der Beispielfamilie
  `beispiel/familie-kuehn.ged`, der (erfundene) Stammbaum ihrer Verwandten
  aus Arnstadt.
- **Forschungsliste** (`Strg+T`): was noch zu suchen ist, und wo. Eine
  Aufgabe gehört zu einer Person – notiert auf ihrer Karte oder auf der
  Seite *Forschung*, mit dem Ort, an dem man suchen will (Archiv,
  Kirchenbuch, Standesamt). Die Liste ordnet nach diesem Ort, erledigte
  stehen darunter. Dazu Vorschläge, was bei den Vorfahren der Stammperson
  fehlt – Eltern, Geburt, Heirat, Tod, eine Quelle –, die nahen
  Generationen zuerst und mit einem Hinweis, wo es stehen könnte („im
  Taufeintrag 1832 in Friedrichroda stehen die Eltern“, seit 1876 „im
  Geburtsregister des Standesamts …“, „getraut wurde meist im Ort der
  Braut“); *Notieren* macht eine Aufgabe daraus. Gedruckt
  (`Strg+P`, *Forschungsliste*) nimmt man sie mit ins Archiv. In der Datei
  steht jede Aufgabe als `1 _TODO` bei der Person (`2 PLAC` der Ort,
  `2 STAT DONE` erledigt), wie bei anderen Programmen auch.
- **Statistik** (`Strg+I`): wie vollständig die Ahnen der Stammperson sind
  (Generation für Generation, mit Ahnenschwund), die häufigsten Nachnamen
  (nach dem Geburtsnamen), Vornamen und Orte, wie alt die Menschen wurden
  (nach dem Jahrhundert ihrer Geburt), das Alter bei der ersten Heirat,
  Kinder je Familie, Geburten und Tode je Monat – als Balken. Gerechnet
  wird nur mit Angaben, die genau genug sind („um 1850“ zählt beim Alter
  nicht mit, ein Monat nur, wenn er dasteht). Ein Klick auf einen Namen
  sucht ihn in der Liste, ein Klick auf einen Ort zeigt ihn auf der Seite
  *Orte*.

  ![Statistik](bilder/statistik.png)
- **Gedenktage** (`Strg+G`): wer heute Geburtstag hat oder hätte, wessen
  Hochzeit sich jährt, wer an diesem Tag starb – darunter die nächsten vier
  Wochen und jeder Monat eines wählbaren Jahres, mit Wochentag. Lebende
  „werden 38“, bei Verstorbenen steht, wie lange es her ist („geboren 1929 ·
  100 Jahre“); runde Jahrestage sind hervorgehoben, eine Hochzeit von
  Lebenden heißt nach 25 Jahren silbern, nach 50 golden, nach 60 diamanten.
  Es zählt nur ein Datum auf den Tag genau; ohne Geburt die Taufe, eine
  geschiedene Ehe nicht, wer am 29. Februar geboren ist, steht in den
  anderen Jahren am 28. *Als Kalender sichern* schreibt eine `.ics`-Datei
  für Outlook, Thunderbird, Google- oder Apple-Kalender (jeder Tag ein
  Termin, der sich jedes Jahr wiederholt), *Drucken* das gewählte Jahr
  Monat für Monat – beide mit dem Schutz der Lebenden wie beim
  Weitergeben.
- **Hilfen für alte Quellen** (`Strg+H`):
  - *Datum aus dem Kirchenbuch*: „Dominica Laetare 1765“, „3. Sonntag nach
    Trinitatis 1712“ (auch „Dom. 3 p. Trin.“), „Montag nach Michaelis 1790“,
    „2. Advent 1800“ – mit Wochentag, julianisch vor 1583 und, wo es darauf
    ankommt (1583 bis 1700), in beiden Kalendern: katholische Gebiete
    rechneten schon gregorianisch, evangelische bis 1700 julianisch. Dieselben
    Angaben versteht jedes Datumsfeld der Karte; das Wort des Kirchenbuchs
    bleibt dabei stehen (`INT 17 MAR 1765 (Laetare 1765)`).
  - *Lexikon*: rund 160 Einträge – 90 alte Berufe (Anspänner, Kossät, Büdner, Häusler …),
    lateinische Wörter der Kirchenbücher (copulati, levantes, 9bris …), alte
    Wörter und Maße. Unter dem Beruf einer Person, die vor 1900 geboren ist,
    steht die Erklärung von selbst.
  - *Im Netz suchen*: FamilySearch, GEDBAS, Matricula (Kirchenbücher nach
    Ort), das Ortsverzeichnis GOV und die Metasuche von genealogy.net,
    vorbelegt mit der gewählten Person. Übermittelt wird nur, was in den
    drei Feldern steht.

## Dateien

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

- Gesichert wird **von selbst**, kurz nachdem man aufgehört hat zu tippen.
  Vor dem ersten Schreiben in eine Datei bleibt ihre alte Fassung als
  Sicherung im Datenordner (die letzten 20 je Datei).
- Hat inzwischen **jemand anders** in dieselbe Datei geschrieben (Ahnenglut
  zweimal offen, ein anderes Programm), wird gefragt, welche Fassung gilt; die
  andere kommt zu den Sicherungen. Dorthin geht der Stand auch, wenn sich die
  Datei nicht schreiben lässt (Stick abgezogen).
- **Rückgängig** (`Strg+Z`, der Pfeil oben links) und **Wiederholen**
  (`Strg+Y`) gehen über alles, was den Stammbaum ändert – auch über eine
  gelöschte Person samt ihren Familien, zusammengeführte Dubletten oder
  einen überall umbenannten Ort. Was man in ein Feld tippt, ist ein Schritt,
  bis man eine andere Person wählt, einen Knopf drückt oder kurz innehält.
  Der Hinweis am Pfeil sagt, was zurückkäme („Rückgängig: Paul Brenner
  gelöscht“). Bis zu 100 Schritte, solange das Programm offen ist; was nach
  dem Rückgängig gilt, wird wieder von selbst gesichert.
- Ohne eigene Datei arbeitet man im **Entwurf**; *Speichern unter* macht eine
  daraus. Wer eine andere Datei öffnet oder einen neuen Stammbaum anfängt,
  verliert ihn nicht: *Den Entwurf zurückholen* (im Menü) zeigt ihn wieder.
- **Baum als Bild oder PDF** (`Strg+E`): PDF zum Drucken, PNG, oder SVG.
- **Als Website sichern** (im Menü): der Stammbaum als kleine Website in
  einem Ordner, die in jedem Browser aufgeht – ohne Server, ohne Netz, zum
  Weitergeben auf einem Stick oder zum Hochladen. Eine Startseite mit dem
  Baum, wie er gerade auf dem Tisch steht, und den Familiennamen; ein
  Verzeichnis aller Namen; je Person eine Seite mit Lebensdaten, Eltern und
  Großeltern, Ehen, Kindern, Geschwistern, Paten, Notizen, Quellen und
  Bildern, jeder Name ein Verweis. Dazu die Daten als GEDCOM-Datei mit den
  Bildern daneben. Hell oder dunkel, wie der Browser eingestellt ist, und
  auch auf dem Telefon lesbar. Lebende sind geschützt wie beim Weitergeben;
  ein Ordner, in dem schon anderes liegt, wird nicht angetastet – nur eine
  Website von Ahnenglut wird beim nächsten Mal erneuert.
- **Lebende schützen**: wer vermutlich noch lebt (kein Tod eingetragen,
  jünger als 110 Jahre; ohne eigene Geburt geschätzt aus Eltern, Partnern
  und Kindern, ohne jeden Anhalt lieber geschützt), steht beim Weitergeben
  nur mit Namen da – im Bild des Baums, in den Berichten, in der Website
  und in *Für andere speichern …*, einer GEDCOM-Kopie für Verwandte oder
  GEDBAS.
  Lebensdaten, Orte, Notizen, Quellen, Bilder und die Heirat bleiben weg;
  auf Wunsch auch die Vornamen („Lebend“). Der eigene Stammbaum bleibt
  vollständig. Die Karte sagt bei jeder Person, ob sie geschützt wird;
  *verstorben* (`1 DEAT Y`) gilt für Tote ohne bekanntes Datum, *immer
  schützen* (`1 RESN privacy`) auch für Verstorbene.
- **Berichte zum Drucken** (`Strg+P`, der Drucker-Knopf über dem Baum oder
  der auf der Karte): die **Ahnenliste** nach Kekulé (Generation für
  Generation, wer zweimal vorkommt, steht beim zweiten Mal als „siehe Nr. 8“),
  die **Nachfahrenliste** mit Nummern wie 1.2.1 samt Ehepartnern und deren
  Eltern, das **Personenblatt** – alles über eine Person auf einer Seite,
  mit Bild –, die **Forschungsliste** und die **Gedenktage** eines Jahres. Links wählt man Bericht, Generationen, Quellen, Bilder und das
  Namensverzeichnis; in der Mitte steht die Vorschau, die jeder Änderung im
  Stammbaum folgt. *Drucken* geht an den gewählten Drucker, *Als PDF …*
  sichert die Datei, *Als Word …* eine `.docx` zum Weiterschreiben: mit
  Vorlagen für Überschriften (sie stehen in Words Navigationsbereich),
  Namen, Erzählung, Belege und Zeitgeschehen, die Porträts rechts neben dem
  Namen, das Namensverzeichnis zweispaltig – Word und LibreOffice öffnen sie
  ohne Rückfrage.
- **Ortsfamilienbuch** (unter *Drucken*): alle Familien eines Ortes, wie in
  den gedruckten Büchern der Vereine – nach dem Familiennamen des Mannes
  durchgezählt, Frauen unter ihrem Geburtsnamen, bei jedem Paar die Heirat,
  Eltern und Kinder. Eine Zahl in Klammern führt zur Familie der Eltern oder
  zur eigenen Familie eines Kindes; bei zwei Ehen verweisen beide Einträge
  aufeinander. Ins Buch kommt, wer im Ort geheiratet, ein Kind taufen lassen
  oder dort gelebt hat; wer nur dort genannt ist, steht unter *Weitere
  Personen*. Am Ende stehen ein Namensverzeichnis, die anderen Orte und die
  Berufe, jeweils mit den Nummern. „Gotha, St. Margarethen“ und
  „Gotha, Hauptfriedhof“ zählen zu Gotha; Lebende sind geschützt wie bei
  allen Berichten.
- **Poster** (unter *Drucken*): Baum, Fächer oder Zeitleiste, wie sie auf
  dem Tisch stehen, auf A4 bis A0 – stehend oder liegend, je nachdem, wie
  sie größer werden; Titel und Ränder wachsen mit. Für den Drucker zu Hause
  verteilt auf A4-Blätter mit Schnittmarken und dem Hinweis, wohin jedes
  gehört – um bis zu 5 % verkleinert, wenn das Blätter spart (A2 auf 6); ein
  ganzes Blatt sichert *Als PDF …* verlustfrei für die Druckerei.
- **Familienchronik** (im Menü oder unter *Drucken*): der Stammbaum erzählt
  in ganzen Sätzen – „Friedrich Wilhelm Brenner wurde am 12. März 1898 in
  Gotha geboren, als Sohn von Johann Georg Brenner (Nr. 16) und Christiane
  Sauer (Nr. 17). Er war Bäcker. Von 1916 bis 1918 leistete er
  Militärdienst.“ Die **Chronik der Vorfahren** beginnt bei den ältesten
  Ahnen und geht Generation für Generation bis zur gewählten Person, je
  Paar die beiden Leben und dann ihre Ehe mit den Kindern; die **Chronik der
  Nachfahren** geht vom Stammvater zu Kindern und Enkeln, die Ehepartner
  kurz. Vorn eine Einleitung (wie viele Menschen, wer am frühesten geboren
  wurde, wo die Familie vor allem lebte), vor jeder Generation auf Wunsch
  das **Zeitgeschehen** ihrer Lebenszeit, dazu Bilder, Quellen und das
  Namensverzeichnis. Wer vermutlich noch lebt, steht in der Gegenwart („Sie
  ist Bibliothekarin“) – und ohne Lebensdaten, wie es unter *Lebende
  Personen* eingestellt ist. Als Word-Datei gesichert, lässt sie sich zu
  einem eigenen Familienbuch weiterschreiben.
- Im Menü liegt eine **Beispielfamilie** zum Ausprobieren – die Familie
  Brenner aus Thüringen, vollständig erfunden; ihre Orte haben schon eine
  Lage, bis auf zwei zum Suchen.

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
nicht. Das Symbol, eine glühende Ahnentafel, zeichnet `installer/symbol.dh`
aus `installer/symbol.svg`.

## Prüfungen

```
dhrt test tests/pruef
```

Die Rechenkerne (Daten, Kalender, Kirchenjahr, Lexikon, Suchadressen, GEDCOM, Ereignisse, Prüfen, Dubletten, Lebende, Forschung, Statistik, Gedenktage, Zusammenführen, Ortsfamilienbuch, Gesichter, Fächer, Zeitleiste, Poster, Website, Karte, Familienchronik, Word, Rückgängig, Verwandtschaft, Verbinden, Quellen, Orte,
Bilder, Lage des Baums, Berichte und ihr Satz, Farben, was der Installer von GTK mitnimmt) sind
ohne Fenster prüfbar; `dhrt run main.dh -- --probe beispiel/familie-brenner.ged`
bedient das Programm selbst an einer Kopie der Datei und schreibt mit, was es
sieht; `--probe-start` tut dasselbe kurz, bis vor den ersten Bericht.

`dhrt run main.dh -- --bilder ORDNER beispiel/familie-brenner.ged` macht die
Bilder für das README. Vorher `AHNENGLUT_DATEN` auf einen leeren Ordner setzen,
sonst gelten die eigenen Einstellungen.

## Lizenz

MIT oder Apache-2.0, nach Wahl.
