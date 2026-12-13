#!/usr/bin/env bash
# Prüft Pflichtinhalte der gemeinsamen Wissensbasis. Exit 1 bei jeder fehlenden/verbotenen Stelle.
set -u
cd "$(dirname "$0")/.."
fail=0
require()    { if [ ! -f "$1" ] || ! grep -Eqi -- "$2" "$1"; then echo "FEHLT: $1: $3"; fail=1; fi; }
require_cs() { if [ ! -f "$1" ] || ! grep -Eq -- "$2" "$1"; then echo "FEHLT: $1: $3"; fail=1; fi; }
forbid()     { if [ -f "$1" ] && grep -Eqi -- "$2" "$1"; then echo "VERBOTEN: $1: $3"; fail=1; fi; }

docs=$(find . -path ./.git -prune -o -name '*.md' -print | sort)

# --- Alle Dokumente (hq ist öffentlich) ---
for f in $docs; do
  forbid "$f" "docs/specs/wallory" "alter Spec-Pfad (heute docs/specs/heimro)"
  forbid "$f" "Pro 19|14,99|Einmalkauf|Freemium|Abo-Modell" "Bezahlmodell (Heimro ist kostenlos)"
  # Nur die öffentliche Kontaktadresse ist erlaubt.
  if grep -Eoi -- "[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}" "$f" | grep -viq "^hallo@nordbriselabs\.de$"; then
    echo "VERBOTEN: $f: Mail-Adresse außer hallo@nordbriselabs.de"; fail=1
  fi
done

# --- Veraltete Namen: nur README.md und decisions/ dürfen sie als Historie nennen ---
for f in brand/*.md product/*.md; do
  forbid "$f" "home-platform" "veraltetes Repo (heute heimro)"
done
forbid product/heimro.md "^\\| Name \\| Wallory" "alter App-Name"

# --- README.md ---
require README.md "brand/" "Verweis brand/"
require README.md "decisions/" "Verweis decisions/"
require README.md "from:" "Übergabe-Label-Konvention"
require README.md "nordbriselabs/heimro" "Verweis auf das App-Repo"
require README.md "docs/specs/heimro/spec.md" "Spec als Quelle"

# --- brand/heimro.md ---
require brand/heimro.md "Lebenszyklus|Übergabe" "Lebenszyklus-Positionierung"
require brand/heimro.md "Leitung" "Funktion Leitungen"
require brand/heimro.md "Kosten" "Funktion Kosten"
require brand/heimro.md "Zielgruppe" "Zielgruppe"
require brand/heimro.md "Hypothese" "Zielgruppen als Hypothesen"
require brand/heimro.md "ADR-0023" "Herkunft des Namens"
forbid  brand/heimro.md "Kassenzettel\\**-Scan|Budget planen|Budget mit" "Funktion jenseits der Spec"

# --- brand/nordbrise-labs.md ---
require brand/nordbrise-labs.md "nützliche Apps" "Selbstverständnis"
require brand/nordbrise-labs.md "Build in Public" "Build in Public"
require brand/nordbrise-labs.md "ohne Gesicht" "gesichtslos"
require brand/nordbrise-labs.md "Impressum.*Name|Name.*Impressum" "Grenze der Anonymität"
require brand/nordbrise-labs.md "kostenlos" "kostenlos"
require brand/nordbrise-labs.md "kein Tracking" "kein Tracking"

# --- brand/tonalitaet.md ---
require_cs brand/tonalitaet.md "Du-Ansprache" "Ansprache per Du"
require brand/tonalitaet.md "keine Werbesprache|nicht werblich" "nicht werblich"

# --- product/heimro.md ---
require product/heimro.md "docs/specs/heimro/spec.md" "Verweis auf die Spec als Quelle"
require product/heimro.md "April 2027" "Beta-Termin"
require product/heimro.md "Mai 2027" "Launch-Termin"
require product/heimro.md "kostenlos" "Preis"
require product/heimro.md "kein Tracking|keine Nutzungsdaten" "kein Tracking"

# --- decisions/ ---
require decisions/README.md "Betroffene Repos" "Format: betroffene Repos"
for f in decisions/2*.md; do
  require "$f" "^## Entscheidung" "Abschnitt Entscheidung"
  require "$f" "^## Begründung" "Abschnitt Begründung"
  require "$f" "Betroffene Repos" "Feld betroffene Repos"
done

if [ "$fail" -eq 0 ]; then echo "OK: alle Prüfungen bestanden"; fi
exit "$fail"
