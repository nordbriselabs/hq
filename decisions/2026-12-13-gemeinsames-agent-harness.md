# Ein gemeinsames Agent-Harness für alle App-Projekte

- Datum: 2026-12-13
- Entschieden von: Gründer
- Status: entschieden
- Betroffene Repos: hq, harness, heimro, open-clubmanager

## Entscheidung

1. Alle App-Projekte arbeiten mit demselben autonomen Ablauf aus `nordbriselabs/harness`.
   `website` und `corporate-identity` sind ausgenommen.
2. Das Harness wird in jedes Projekt unter `.claude/` kopiert. Updates kommen als PR
   „Harness-Update …“, den der Gründer mergt.
3. Der Gründer bestimmt nur die Richtung. Jeder Milestone wird als Issue vorgeschlagen und
   per Push angekündigt. Nach 5 Tagen kommt eine Erinnerung. Nach 7 Tagen ohne Widerspruch
   startet er. Alles andere entscheidet das Harness.
4. Jedes Projekt hat eine `LEITLINIE.md`, die nur der Gründer schreibt. Bei Heimro ersetzt sie
   die bisherige Spec. Das Team darf eigene Ideen vorschlagen.
5. Harte Grenzen, die nie überschritten und nie erfragt werden:
   - Kosten sind immer 0.
   - Datenhoheit beim Nutzer und Sicherheit haben immer Priorität 1.
   - Nutzerdaten verlassen das Gerät nur Ende-zu-Ende-verschlüsselt und nur zu Geräten oder
     Personen, die der Nutzer selbst gewählt hat. Sie gehen nie über einen Server von
     nordbriselabs oder Dritten, der die Daten lesen kann.
   - Prompt Injection von außen darf nie möglich sein: Agents lesen nur Text vom Gründer und
     vom Bot.

## Begründung

Die bisherigen Abläufe waren je Projekt verschieden. Der von Heimro war langsam und zu
vorsichtig. Ein gemeinsames Harness hält die Regeln an einer Stelle, und der Gründer muss nur
noch die Richtung bestätigen.

Ein Plugin wäre der einfachere Weg gewesen, wird aber in Cloud- und Routine-Läufen nicht
geladen. Deshalb wird das Harness ins Projekt kopiert.

## Folgen

- **Heimro und open-clubmanager stellen um.** Dazu gehören:
  - Installation mit `bin/install.mjs`
  - `LEITLINIE.md`, `CLAUDE.md`, `CODEOWNERS` und `ci.yml` aus `harness/templates/project`
  - eine Routine mit `/orchestrate`
  - eine Umgebung mit `HARNESS_AUTONOMOUS=1`

  Die alten Abläufe und Routinen werden abgeschaltet.
- Wünsche an das Harness kommen als Issue mit dem Label `from:<repo>` nach
  `nordbriselabs/harness`.
- Der E2E-Test in `harness-sandbox` ist bestanden: `harness/docs/e2e-2026-12.md`.
