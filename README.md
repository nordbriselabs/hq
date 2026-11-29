# hq – gemeinsames Wissen von Nordbrise Labs

Hier liegt, was alle Repos von Nordbrise Labs gleich wissen müssen. Die Repos und ihre
Agents **lesen** hier. Ändern lässt sich `hq` nur per Pull Request, den der Gründer merged.

| Ordner | Inhalt |
|---|---|
| `brand/` | Marke Nordbrise Labs, Marke der Hausakte-App, Tonalität, Zielgruppen |
| `product/` | Kurzfassung der Produktfakten mit Verweis auf die Quelle |
| `decisions/` | Entscheidungs-Logbuch: eine Datei pro Entscheidung, die mehr als ein Repo betrifft |

## Repos

| Repo | Zweck |
|---|---|
| `nordbriselabs/home-platform` | Apps rund ums Zuhause (heute: Wallory) und `home-core`; Quelle für Produktfakten und Termine |
| `nordbriselabs/marketing` | Marketing-Agents: Strategie, Recherche, Inhalte, Berichte |
| Support (später) | Kundenkommunikation und Support |

## Wie die Repos zusammenspielen

1. **Wissen** steht hier. Kein Repo kopiert Marke oder Produktfakten, sondern verweist
   hierher.
2. **Entscheidungen**, die mehr als ein Repo betreffen, kommen als Datei nach
   `decisions/` (Format: [`decisions/README.md`](decisions/README.md)).
3. **Übergaben** zwischen Repos laufen als Issue im Ziel-Repo mit dem Label
   `from:<quell-repo>`, zum Beispiel `from:marketing` oder `from:support`. Ein solches
   Issue ist eine Info. Produktwünsche an `home-platform` eröffnet der Gründer selbst als
   „Idee für Wallory“.

Bei Widerspruch gilt für Produktfakten und Termine die Spec in `home-platform`
(`docs/specs/wallory/spec.md`).

## Prüfen

```bash
bash scripts/check-docs.sh
```
