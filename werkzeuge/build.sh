#!/usr/bin/env bash
# Baut ein Open-Source-Werkzeug in fester Version für paulflacko.github.io/werkzeuge/<slug>/
# Aufruf: werkzeuge/build.sh <slug> <ausgabe-ordner>
set -euo pipefail
slug=$1
out=$(realpath -m "$2")
here=$(cd "$(dirname "$0")" && pwd)
line=$(grep "^$slug|" "$here/versionen.env") || { echo "Unbekanntes Werkzeug: $slug" >&2; exit 1; }
IFS='|' read -r _ repo branch sha <<<"$line"
base="/werkzeuge/$slug/"
work=$(mktemp -d)
src="$work/src"

clone() { # klont genau den festgelegten Commit
  git init -q "$src"
  git -C "$src" remote add origin "https://github.com/$repo"
  if [ $# -gt 0 ]; then git -C "$src" sparse-checkout set "$@"; fi
  git -C "$src" fetch -q --depth 1 --filter=blob:none origin "$sha"
  git -C "$src" checkout -q FETCH_HEAD
}

rm -rf "$out"; mkdir -p "$out"
case "$slug" in
  drawio)
    clone src/main/webapp LICENSE
    cp -r "$src/src/main/webapp/." "$out/"
    rm -rf "$out/WEB-INF" "$out/META-INF"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  cyberchef)
    clone
    cp -r "$src/." "$out/"
    rm -rf "$out/.git" "$out"/CyberChef_*.zip "$out/BundleAnalyzerReport.html"
    git -C "$src" fetch -q --depth 1 origin master && git -C "$src" show FETCH_HEAD:LICENSE > "$out/LIZENZ.txt"
    ;;
  falstad)
    clone
    (cd "$src/ts" && npm ci --no-audit --no-fund && npx vite build)
    cp -r "$src/ts/dist/." "$out/"
    cp "$src/COPYING.txt" "$out/LIZENZ.txt"
    # Startseite → Simulator
    [ -f "$out/index.html" ] || printf '<!doctype html><meta charset="utf-8"><meta http-equiv="refresh" content="0; url=circuitjs.html"><a href="circuitjs.html">Zum Simulator</a>\n' > "$out/index.html"
    ;;
  omnitools)
    clone
    # Hash-Router: Unterseiten funktionieren auf GitHub Pages auch nach dem Neuladen
    sed -i 's/BrowserRouter/HashRouter/g' "$src/src/components/App.tsx"
    # Übersetzungen relativ zum Unterordner laden
    sed -i "s#'/locales/#import.meta.env.BASE_URL + 'locales/#" "$src/src/i18n/index.ts"
    grep -q "BASE_URL + 'locales/" "$src/src/i18n/index.ts"
    (cd "$src" && npm ci --no-audit --no-fund && npx vite build --base "$base")
    cp -r "$src/dist/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  it-tools)
    clone
    sed -i 's/createWebHistory/createWebHashHistory/g' "$src/src/router.ts"
    (cd "$src" && corepack enable >/dev/null 2>&1 || true; cd "$src" && npx -y pnpm@9.11.0 install --frozen-lockfile && BASE_URL="$base" npx -y pnpm@9.11.0 exec vite build)
    cp -r "$src/dist/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  bentopdf)
    clone
    (cd "$src" && npm ci --no-audit --no-fund && BASE_URL="${base%/}" npm run build)
    cp -r "$src/dist/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  squoosh)
    clone
    (cd "$src" && npm ci --no-audit --no-fund && npm run build)
    cp -r "$src/build/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    # Squoosh erwartet, im Wurzelverzeichnis zu liegen: absolute Pfade auf den Unterordner umbiegen
    rm -f "$out/_headers" "$out/_redirects"
    find "$out" -type f \( -name '*.js' -o -name '*.html' -o -name '*.json' -o -name '*.css' \) \
      -exec sed -i -E "s#([\"'(])/(c/|serviceworker\.js|manifest\.json|editor|index\.html|\?utm)#\1${base}\2#g" {} +
    mkdir -p "$out/editor" && cp "$out/index.html" "$out/editor/index.html"
    ;;
  excalidraw)
    clone
    (cd "$src" && npx -y pnpm@11 install --frozen-lockfile && cd excalidraw-app && VITE_APP_DISABLE_SENTRY=true VITE_APP_ENABLE_TRACKING=false npx -y pnpm@11 exec vite build --base "$base")
    cp -r "$src/excalidraw-app/build/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  *) echo "Kein Bauweg für $slug" >&2; exit 1 ;;
esac

# Herkunftsnachweis (für GPL/AGPL: Quelltext der genauen Version)
cat > "$out/QUELLE.txt" <<TXT
$slug – unveränderte bzw. minimal angepasste Kopie von https://github.com/$repo
Version (Commit): $sha
Quelltext dieser Version: https://github.com/$repo/tree/$sha
Bauweise und Anpassungen: https://github.com/paulflacko/paulflacko.github.io/blob/main/werkzeuge/build.sh
Lizenz: siehe LIZENZ.txt
TXT
rm -rf "$work"
echo "✓ $slug → $out ($(du -sh "$out" | cut -f1))"
