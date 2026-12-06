# Entwicklungsnotizen – Pfeile für FreeGEOS

## Ziel

Ein eigenständiges, natives FreeGEOS-Puzzlespiel. Die Bedienung und die
Grundidee orientieren sich an „Arrows“ auf dem iPhone. Es werden keine
Unity-Komponenten oder fremden Spielquellen übernommen.

## Architektur von Version 0.1

- `PfeileProcessClass`: Initialisierung der Anwendung.
- `PfeileContentClass`: Inhalt der GenView.
- `PfeilePageClass`: Zeichnen und Mausereignisse.
- `Pfeil`: aktiver Zustand, Anzahl der Punkte, Austrittsrichtung und
  Linienpunkte.
- `CanArrowLeave()`: prüft die Segmente anderer Pfeile gegen den
  Strahl vor der ausgewählten Pfeilspitze.
- `HandleClick()`: verarbeitet Auswahl, Leben und Levelabschluss.

## Bekannte Grenzen des Prototyps

1. Es gibt nur ein fest eingebautes Test-Level.
2. Die Kollisionsprüfung ist für orthogonale Segmente ausgelegt.
3. Die Linienzüge werden zunächst aus geraden Teilstrecken gezeichnet;
   abgerundete Ecken sind noch nicht umgesetzt.
4. Die Pfeile werden bei erfolgreichem Zug sofort entfernt; eine
   Animation fehlt.
5. Rückgängig, Speichern, Levelauswahl und Einstellungen fehlen.
6. Ein erfolgreicher nativer Build und Laufzeittest müssen noch mit
   dem konkreten FreeGEOS-SDK durchgeführt werden.

## Nächste Schritte

1. Quelltext mit dem FreeGEOS-SDK kompilieren und Compilerfehler beheben.
2. Mauskoordinaten und Spielfeldskalierung in der Zielumgebung prüfen.
3. Test-Level so korrigieren, dass die Blockaden und Lösungsfolge
   nachvollziehbar sind.
4. Pfeile mit abgerundeten Ecken und gefüllten Spitzen zeichnen.
5. Rückgängig und Neustart als sichtbare Bedienelemente ergänzen.
6. Leveldaten aus Dateien laden und weitere Level erstellen.
7. Spielstand und Fortschritt speichern.
8. Hilfe, Info-Fenster, Symbol und vollständige deutsche Anleitung ergänzen.

## Build

Im SDK-Projektverzeichnis:

```text
mkmf
pmake
```

Die erzeugte `pfeile.geo` wird in `WORLD` der FreeGEOS-Installation
kopiert. Der genaue Build wird nach dem ersten SDK-Test dokumentiert.

## Abgleich mit dem vorhandenen GOC-Projekt

Die Projektstruktur und die Geode-Parameter wurden mit dem bereits vorhandenen
Projekt `JMGeithain/freegeos-test/GTSFree` abgeglichen:

- `name`, `longname`, `tokenchars`, `tokenid`, `type`, `class` und
  `appobj` folgen dessen `.gp`-Aufbau.
- `GenApplicationClass`, `GenPrimaryClass`, `GenViewClass`,
  `VisContentClass` und die eigene `VisClass` folgen dessen GOC-Muster.
- Die Tastaturweiterleitung ist wie dort in der Content-Klasse vorgesehen.
- Die Seite meldet eine feste Dokumentgröße von 640 x 460 Pixel.

Die GOC-Datei ist bewusst auf ASCII beschränkt. Das vermeidet einen
Zeichensatzkonflikt beim Ablegen über die GitHub-Dateiverwaltung. Sichtbare
deutsche Texte sind im Prototyp deshalb teilweise ohne Umlaute geschrieben.

## Test des fest eingebauten Levels

Die in `levels/LEVEL01.TXT` dokumentierte Folge wurde anhand der
Kollisionsfunktion des Quelltexts rechnerisch durchgespielt:

1. Pfeil 2
2. Pfeil 1
3. Pfeil 3
4. Pfeil 4
5. Pfeil 5
6. Pfeil 6

Damit ist die angegebene Folge für die aktuelle Datenstruktur freigegeben.
Das ersetzt keinen Test in der laufenden FreeGEOS-Oberfläche.

## Noch offene technische Prüfung

- GOC/Watcom/GLUE-Build mit der konkreten lokalen Toolchain
- Fensterkoordinaten und Mausereignisse in der Zielumgebung
- tatsächliche Tastaturfokussierung nach dem Mausklick
- Darstellung bei abweichender Bildschirmauflösung
- Laufzeittest von Sieg, Niederlage und Neustart
