# Gemeinsames Wissen liegt im Repo hq

- Datum: 2026-11-29
- Entschieden von: Gründer
- Status: entschieden
- Betroffene Repos: hq, marketing, home-platform, Support (später)

## Entscheidung

Marke, Produktfakten und das Entscheidungs-Logbuch liegen in `nordbriselabs/hq`. Die
Repos tauschen sich über Issues mit dem Label `from:<quell-repo>` aus.

## Begründung

Mehrere Repos mit eigenen Agents brauchen dasselbe Wissen. Ein eigenes Repo ist sauberer
als eine Ablage im Marketing-Repo.

## Folgen

Marketing und Support kopieren keine Markentexte, sondern lesen hier. Produktfakten und
Termine kommen weiter aus der Spec in `home-platform`.
