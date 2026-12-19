# nordbriselabs

> **In English:** nordbriselabs is a small, non-commercial lab that builds useful apps and tools
> in public. This repository says what nordbriselabs is, where things live and how we write.

**nordbriselabs** (ausgeschrieben Nordbrise Labs) ist ein kleines, nicht-kommerzielles Projekt:
Wir bauen nützliche Apps und Werkzeuge für den Alltag und machen das offen. Die Projekte sind
Open Source oder Source-available; welche Lizenz gilt, steht im jeweiligen Repo.

Dieses Repo (`hq`) beantwortet nur: Was ist nordbriselabs, wo liegt was, wie treten wir auf
und wie schreiben wir. Alles Projektspezifische steht im Projekt selbst.

## Wo liegt was

| Was | Wo |
|---|---|
| Homepage | [nordbriselabs.de](https://nordbriselabs.de) (Quellcode: `nordbriselabs/website`, privat) |
| Corporate Identity (Logo, Farben, Schriften, Design-Tokens) | `nordbriselabs/corporate-identity` |
| Tonalität | [`tonalitaet.md`](tonalitaet.md) |
| Wie wir arbeiten | [`grundsaetze.md`](grundsaetze.md) |
| Entscheidungen, die mehrere Repos betreffen | [`decisions/`](decisions/) |
| Projektstatus, live von GitHub | [`status/`](status/), veröffentlicht über GitHub Pages |
| Kontakt | info@nordbriselabs.de |

## Projekte

| Projekt | Was | Lizenz |
|---|---|---|
| [Heimro](https://github.com/nordbriselabs/heimro) | Digitale Hausakte fürs Smartphone, offline und ohne Konto | PolyForm Noncommercial 1.0.0 (Source-available) |

Archiviert: `home-platform` (Vorgänger von `heimro`).

## Wie die Repos zusammenspielen

- Jedes Projekt entscheidet in seinem eigenen Repo (in `heimro` als ADR unter `docs/adr/`).
  Nur was mehrere Repos betrifft, kommt nach [`decisions/`](decisions/).
- Übergaben zwischen Repos laufen als Issue im Ziel-Repo mit dem Label `from:<quell-repo>`,
  zum Beispiel `from:hq`.
- Geändert wird `hq` nur per Pull Request, den der Gründer merged.

## Prüfen

```bash
bash scripts/check-docs.sh
```
