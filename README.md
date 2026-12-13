# hq – gemeinsames Wissen von Nordbrise Labs

> **In English:** This repository holds the brand, voice and cross-repository decisions of
> Nordbrise Labs. The app itself lives in [`nordbriselabs/heimro`](https://github.com/nordbriselabs/heimro).

Hier steht, was alle Repos von Nordbrise Labs gleich wissen müssen: Marke, Tonalität, eine
Kurzfassung der Produktfakten und Entscheidungen, die mehr als ein Repo betreffen. Repos und
ihre Agents **lesen** hier. Geändert wird `hq` nur per Pull Request, den der Gründer merged.

Das Repo ist öffentlich. Hier stehen keine personenbezogenen Daten, keine Zugangsdaten und
nichts, was nicht auch in einem Store-Eintrag stehen dürfte.

| Ordner | Inhalt |
|---|---|
| [`brand/`](brand/) | Marke Nordbrise Labs, Marke Heimro, Tonalität |
| [`product/`](product/) | Kurzfassung der Produktfakten mit Verweis auf die Spec |
| [`decisions/`](decisions/) | Entscheidungs-Logbuch: eine Datei pro Entscheidung, die mehr als ein Repo betrifft |

## Repos

| Repo | Sichtbarkeit | Zweck |
|---|---|---|
| [`nordbriselabs/heimro`](https://github.com/nordbriselabs/heimro) | öffentlich | Monorepo der Wohnen-Apps: die App Heimro und `home-core`; Quelle für Produktfakten, Termine und ADRs |
| `nordbriselabs/hq` | öffentlich | dieses Repo |
| `nordbriselabs/website` | privat | Website von Nordbrise Labs |

`home-platform` ist archiviert und durch `heimro` ersetzt. Verweise wie `#225` in älteren
Dateien von `heimro` zeigen auf dieses private Archiv.

## Wie die Repos zusammenspielen

1. **Wissen** steht hier. Kein Repo kopiert Markentexte, sondern verweist hierher.
2. **Produktfakten und Termine** stehen in der Spec von `heimro`
   ([`docs/specs/heimro/spec.md`](https://github.com/nordbriselabs/heimro/blob/main/docs/specs/heimro/spec.md)).
   Bei Widerspruch gilt die Spec.
3. **Entscheidungen innerhalb eines Repos** bleiben dort (in `heimro` als ADR unter
   `docs/adr/`). Entscheidungen, die mehr als ein Repo betreffen, kommen als Datei nach
   `decisions/` (Format: [`decisions/README.md`](decisions/README.md)).
4. **Übergaben** zwischen Repos laufen als Issue im Ziel-Repo mit dem Label
   `from:<quell-repo>`, zum Beispiel `from:hq` oder `from:website`. Ein solches Issue ist eine
   Info. Produktwünsche an `heimro` eröffnet der Gründer selbst als Idee (Label `idea`).

## Prüfen

```bash
bash scripts/check-docs.sh
```
