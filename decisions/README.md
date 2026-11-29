# Entscheidungs-Logbuch

Eine Datei pro Entscheidung, die **mehr als ein Repo** betrifft. Entscheidungen innerhalb
eines Repos bleiben dort (z. B. ADRs in `home-platform`).

Dateiname: `JJJJ-MM-TT-<thema>.md`

```markdown
# <Titel>

- Datum: JJJJ-MM-TT
- Entschieden von: Gründer
- Status: entschieden | vorläufig | ersetzt durch <Datei>
- Betroffene Repos: marketing, home-platform, …

## Entscheidung
## Begründung
## Folgen
```

Für jedes Repo unter „Betroffene Repos“ gibt es ein Übergabe-Issue mit dem Label
`from:<quell-repo>`. Anfangs legt Claude es an, später ein Workflow.
