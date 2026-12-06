# Pfeile für FreeGEOS

**Pfeile** ist ein eigenständiges Pfeil-Puzzlespiel für FreeGEOS / PC/GEOS. Die Spielidee orientiert sich am iPhone-Spiel „Arrows“; Quelltext, Grafiken und Umsetzung werden eigenständig erstellt.

## Entwicklungsstand

**Version 0.1 – technischer Prototyp**

- native FreeGEOS-Anwendung in GOC/C
- Spielfeld mit orthogonalen Linienzügen und Pfeilspitzen
- Mausbedienung: Pfeil anklicken
- Prüfung, ob der Weg in Pfeilrichtung frei ist
- drei Leben, Levelanzeige und Neustart
- Tastatur: **R** startet das Level neu

Der Prototyp enthält zunächst ein festes Test-Level. Leveldateien, Rückgängig-Funktion, Fortschrittsspeicherung, Menüs und weitere Level folgen in späteren Ausbaustufen.

## Bauen

Das Projekt ist für das FreeGEOS-SDK aus [bluewaysw/pcgeos](https://github.com/bluewaysw/pcgeos) vorgesehen.

1. Den Ordner `Pfeile` nach `%LOCAL_ROOT%\Appl\Pfeile` kopieren.
2. In diesem Verzeichnis `mkmf` ausführen.
3. Mit `pmake` bauen.
4. `pfeile.geo` in den Ordner `WORLD` der FreeGEOS-Installation kopieren.

Die genaue SDK-/Compiler-Version und ein nativer Laufzeittest werden in der weiteren Entwicklung dokumentiert.

## Projektstruktur

| Pfad | Inhalt |
|---|---|
| `Pfeile/pfeile.goc` | Anwendung, Spielfeld, Pfeile und Spielregeln |
| `Pfeile/pfeile.gp` | Geode-Parameter |
| `levels/LEVEL01.TXT` | Beschreibung des ersten Test-Levels |
| `docs/ENTWICKLUNG.md` | Architektur und Entwicklungsplan |
| `LIESMICH.TXT` | Deutsche Installations- und Spielanleitung |

## Lizenz

MIT. Siehe [LICENSE](LICENSE).
