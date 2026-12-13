# hq wird öffentlich und folgt der neuen Repo-Struktur

- Datum: 2026-12-13
- Entschieden von: Gründer
- Status: entschieden
- Betroffene Repos: hq, heimro, website

## Entscheidung

1. `nordbriselabs/hq` wird öffentlich.
2. Die App heißt Heimro und lebt im öffentlichen Monorepo `nordbriselabs/heimro`.
   `home-platform` ist archiviert. `hq` verweist nur noch auf `heimro`.
3. `hq` enthält Marke, Tonalität, eine Kurzfassung der Produktfakten und Entscheidungen, die
   mehr als ein Repo betreffen. Produktfakten und Termine kommen aus der Spec in `heimro`.
4. In `hq` stehen keine personenbezogenen Daten, keine Zugangsdaten und keine internen
   Pläne, die nicht öffentlich sein dürfen.

## Begründung

Heimro ist kostenlos, source-available und wird „in Public“ gebaut. Ein öffentliches `hq`
passt dazu und macht Marke und Entscheidungen für alle nachvollziehbar. Die alten Inhalte
beschrieben noch Wallory, ein Bezahlmodell und `home-platform`; sie wurden neu geschrieben.

## Folgen

- Die bisherigen Einträge im Logbuch sind durch ADR-0022 (nur Endnutzer-Apps, ohne Server)
  und ADR-0023 (Umbenennung in Heimro) in `heimro` überholt und liegen nur noch in der
  Git-Historie.
- `scripts/check-docs.sh` prüft, dass keine Verweise auf `home-platform`, kein Bezahlmodell
  und keine fremden Mail-Adressen in `hq` landen.
- Die Git-Historie bleibt sichtbar. Sie enthält keine personenbezogenen Daten.
