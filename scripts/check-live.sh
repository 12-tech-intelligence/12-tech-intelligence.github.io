#!/usr/bin/env bash
# Checks that the live pages answer and contain the expected text.
# Usage: bash scripts/check-live.sh [address]
set -u
base=${1:-https://12-tech-intelligence.github.io}
bad=0
check() { # path, expected text ("" = only check that it answers)
  local body
  body=$(mktemp)
  if ! curl -fsSL --retry 3 --retry-delay 5 --retry-all-errors --max-time 30 -o "$body" "$base$1"; then echo "DOWN  $1"; bad=1
  elif [ -n "$2" ] && ! grep -qF "$2" "$body"; then echo "WRONG CONTENT  $1"; bad=1
  else echo "OK  $1"; fi
  rm -f "$body"
}
check / "Vos systèmes restent allumés."
check /en/ "Your systems stay on."
check /support/ "Qui garde votre site allumé."
check /en/support/ "Who keeps your site on."
check /simulation/ "projet pilote"
check /diagnostic/ "Première visite d'un site."
check /en/diagnostic/ "First visit to a site."
check /rapport/ "Un mois d'électricité, sur une page."
check /en/rapport/ "One month of power, on one page."
check /securite/ "Un e-mail suspect, une clinique qui continue."
check /en/securite/ "A suspicious email, a clinic that keeps working."
check /assets/style.css ".wrap"
check /assets/logo.png ""
check /assets/three/three.module.js "Three.js"
check /assets/three/three.core.js "Three.js"
exit $bad
