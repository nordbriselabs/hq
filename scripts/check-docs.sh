#!/usr/bin/env bash
# Prüft Pflichtinhalte von hq. Exit 1 bei jeder fehlenden/verbotenen Stelle.
set -u
cd "$(dirname "$0")/.."
fail=0
require()    { if [ ! -f "$1" ] || ! grep -Eqi -- "$2" "$1"; then echo "FEHLT: $1: $3"; fail=1; fi; }
require_cs() { if [ ! -f "$1" ] || ! grep -Eq -- "$2" "$1"; then echo "FEHLT: $1: $3"; fail=1; fi; }

# --- Alle Dokumente: hq ist öffentlich, nur die öffentliche Kontaktadresse ist erlaubt ---
while IFS= read -r f; do
  if grep -Eoi -- "[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}" "$f" | grep -viq "^hallo@nordbriselabs\.de$"; then
    echo "VERBOTEN: $f: Mail-Adresse außer hallo@nordbriselabs.de"; fail=1
  fi
done < <(find . -path ./.git -prune -o -name '*.md' -print)

# --- README.md: Was und wo ---
require README.md "nordbriselabs\.de" "Homepage"
require README.md "corporate-identity" "Ort der Corporate Identity"
require README.md "tonalitaet\.md" "Verweis Tonalität"
require README.md "grundsaetze\.md" "Verweis Grundsätze"
require README.md "decisions/" "Verweis decisions/"
require README.md "from:" "Übergabe-Label-Konvention"
require README.md "hallo@nordbriselabs\.de" "Kontakt"

# --- tonalitaet.md ---
require_cs tonalitaet.md "Du-Ansprache" "Ansprache per Du"
require tonalitaet.md "keine Werbesprache|nicht werblich" "nicht werblich"

# --- grundsaetze.md ---
require grundsaetze.md "In Public" "Build in Public"
require grundsaetze.md "Lizenz" "Lizenz pro Projekt"
require grundsaetze.md "Kein Tracking" "kein Tracking"
require grundsaetze.md "ohne Gesicht" "Auftreten ohne Gesicht"
require grundsaetze.md "Impressum" "Grenze der Anonymität"
require grundsaetze.md "personenbezogenen Daten" "keine personenbezogenen Daten"

# --- decisions/ ---
require decisions/README.md "Betroffene Repos" "Format: betroffene Repos"
for f in decisions/2*.md; do
  require "$f" "^## Entscheidung" "Abschnitt Entscheidung"
  require "$f" "^## Begründung" "Abschnitt Begründung"
  require "$f" "Betroffene Repos" "Feld betroffene Repos"
done

if [ "$fail" -eq 0 ]; then echo "OK: alle Prüfungen bestanden"; fi
exit "$fail"
