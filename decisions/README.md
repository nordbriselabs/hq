# Entscheidungs-Logbuch

Eine Datei pro Entscheidung, die **mehr als ein Repo** betrifft. Entscheidungen innerhalb
eines Repos bleiben dort (in `heimro` als ADR unter `docs/adr/`).

Dateiname: `JJJJ-MM-TT-<thema>.md`

```markdown
# <Titel>

- Datum: JJJJ-MM-TT
- Entschieden von: Gründer
- Status: entschieden | vorläufig | ersetzt durch <Datei>
- Betroffene Repos: hq, heimro, website, …

## Entscheidung
## Begründung
## Folgen
```

Für jedes Repo unter „Betroffene Repos“ außer `hq` gibt es ein Übergabe-Issue mit dem Label
`from:hq`.

Das Logbuch wurde am 2026-12-13 neu begonnen. Ältere Einträge (aus der Zeit von
`home-platform` und „Wallory“) stehen in der Git-Historie dieses Repos.
