# Pfeile für FreeGEOS

**Pfeile** ist ein eigenständiges Pfeil-Puzzlespiel für FreeGEOS / PC/GEOS 2.x und neuer. Die Spielidee orientiert sich am iPhone-Spiel „Arrows“; Quelltext und Umsetzung werden eigenständig erstellt.

## Entwicklungsstand

**Version 0.1 – technischer Prototyp, Build noch ausstehend**

- native FreeGEOS-Anwendung in GOC/C
- Spielfeld mit orthogonalen Linienzügen und Pfeilspitzen
- Mausbedienung: Pfeil anklicken
- Prüfung, ob der Weg in Pfeilrichtung frei ist
- drei Leben, Levelanzeige und Neustart
- Tastatur: **R** startet das Level neu

Der Prototyp enthält zunächst ein fest eingebautes Test-Level. Leveldateien, Rückgängig-Funktion, Fortschrittsspeicherung, Menüs und weitere Level folgen später.

## Bauen mit dem FreeGEOS-SDK

Das Projekt verwendet die klassische GOC/C-Buildumgebung aus [bluewaysw/pcgeos](https://github.com/bluewaysw/pcgeos), wie sie auch für das Projekt [FreeGEOS Test](https://github.com/JMGeithain/freegeos-test) verwendet wird.

1. Den Ordner `Pfeile` nach `%LOCAL_ROOT%\Appl\Pfeile` kopieren.
2. In diesem Verzeichnis `mkmf` ausführen.
3. Mit `pmake` bauen.
4. Die erzeugte `pfeile.geo` in den Ordner `WORLD` der FreeGEOS-Installation kopieren oder mit `pcs` in die laufende Zielumgebung übertragen.

Voraussetzung ist eine installierte GOC/GLUE-Toolchain mit Open Watcom. Der Build wurde noch nicht ausgeführt; die Kompatibilität der einzelnen Quelldateien ist deshalb noch nicht bestätigt.

## Projektstruktur

| Pfad | Inhalt |
|---|---|
| `Pfeile/pfeile.goc` | Anwendung, Spielfeld, Pfeile und Spielregeln |
| `Pfeile/pfeile.gp` | Geode-Parameter |
| `levels/LEVEL01.TXT` | Beschreibung und Test-Lösungsfolge für Level 1 |
| `docs/ENTWICKLUNG.md` | Architektur und Entwicklungsplan |
| `LIESMICH.TXT` | Deutsche Installations- und Spielanleitung |

## Lizenz

MIT. Siehe [LICENSE](LICENSE).
