#!/usr/bin/env bash
# Checks that every local link, image, script and #section in the pages exists.
# Run from anywhere: bash scripts/check-links.sh
set -u
cd "$(dirname "$0")/.." || exit 1
bad=0; count=0
while IFS= read -r page; do
  dir=$(dirname "$page")
  while IFS= read -r link; do
    case "$link" in http:*|https:*|mailto:*|"") continue;; esac
    count=$((count+1))
    path=${link%%#*}; anchor=""; [[ "$link" == *"#"* ]] && anchor=${link#*#}
    case "$path" in "") target=$page;; /*) target=".$path";; *) target="$dir/$path";; esac
    [ -d "$target" ] && target="${target%/}/index.html"
    if [ ! -f "$target" ]; then echo "MISSING  $page -> $link"; bad=1
    elif [ -n "$anchor" ] && ! grep -q "id=\"$anchor\"" "$target"; then echo "NO SECTION  $page -> $link"; bad=1; fi
  done < <(grep -oE '(href|src)="[^"$]*"|"(\.\./)+assets/[^"]*"' "$page" | sed -E 's/^(href|src)=//; s/"//g')
done < <(find . -name '*.html' -not -path './.git/*')
echo "Checked $count local links."
exit $bad
