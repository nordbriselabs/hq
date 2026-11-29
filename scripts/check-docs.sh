#!/usr/bin/env bash
# Prüft Pflichtinhalte der gemeinsamen Wissensbasis. Exit 1 bei jeder fehlenden/verbotenen Stelle.
set -u
cd "$(dirname "$0")/.."
fail=0
require() { if [ ! -f "$1" ] || ! grep -Eqi -- "$2" "$1"; then echo "FEHLT: $1: $3"; fail=1; fi; }
require_cs() { if [ ! -f "$1" ] || ! grep -Eq -- "$2" "$1"; then echo "FEHLT: $1: $3"; fail=1; fi; }
forbid()  { if [ -f "$1" ] && grep -Eqi -- "$2" "$1"; then echo "VERBOTEN: $1: $3"; fail=1; fi; }

# --- README.md ---
require README.md "brand/" "Verweis brand/"
require README.md "decisions/" "Verweis decisions/"
require README.md "from:" "Übergabe-Label-Konvention"

# --- brand/app.md ---
require brand/app.md "Lebenszyklus|Übergabe" "Lebenszyklus-Positionierung"
require brand/app.md "Leitung" "Funktion Leitungen"
require brand/app.md "Anleitung" "Funktion Anleitungen"
require brand/app.md "Kosten" "Funktion Kosten"
require brand/app.md "Kassenzettel" "Funktion Kassenzettel fotografieren"
forbid  brand/app.md "Kassenzettel\\**-Scan|Budget planen|Budget mit" "Funktion jenseits der Spec"
require brand/app.md "Zielgruppe" "Zielgruppe"
require brand/app.md "Hypothese" "Zielgruppen als Hypothesen"
require brand/app.md "Heimro" "Arbeitsname"

# --- brand/nordbrise-labs.md ---
require brand/nordbrise-labs.md "nützliche Apps" "Selbstverständnis"
require brand/nordbrise-labs.md "Build in Public" "Build in Public"
require brand/nordbrise-labs.md "ohne Gesicht|gesichtslos" "gesichtslos"
require brand/nordbrise-labs.md "Impressum.*Name|Name.*Impressum" "Grenze der Anonymität"
require decisions/2026-11-29-marketing-grundregeln.md "Impressum.*Name|Name.*Impressum" "Grenze der Anonymität"

# --- brand/tonalitaet.md ---
require_cs brand/tonalitaet.md "Du-Ansprache" "Ansprache per Du"
require brand/tonalitaet.md "keine Werbesprache|nicht werblich" "nicht werblich"

# --- product/app.md ---
require product/app.md "docs/specs/wallory/spec.md" "Verweis auf die Spec als Quelle"
require product/app.md "April 2027" "Beta-Termin"
require product/app.md "Mai 2027" "Launch-Termin"
require product/app.md "kein Tracking|keine Nutzungsdaten" "kein Tracking"

# --- decisions/ ---
require decisions/README.md "Betroffene Repos" "Format: betroffene Repos"
for f in decisions/2*.md; do
  require "$f" "^## Entscheidung" "Abschnitt Entscheidung"
  require "$f" "^## Begründung" "Abschnitt Begründung"
  require "$f" "Betroffene Repos" "Feld betroffene Repos"
done

if [ "$fail" -eq 0 ]; then echo "OK: alle Prüfungen bestanden"; fi
exit "$fail"
