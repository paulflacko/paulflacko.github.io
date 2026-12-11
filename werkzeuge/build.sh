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
  openscad)
    clone
    # Basis-Adresse für den Unterordner setzen ("homepage" steuert die Pfade)
    (cd "$src" && node -e "const f='package.json',p=require('./'+f);p.homepage='https://paulflacko.github.io$base';require('fs').writeFileSync(f,JSON.stringify(p,null,2))" \
      && npm ci --no-audit --no-fund && npm run build:all)
    cp -r "$src/dist/." "$out/"
    cp "$src/LICENSE.md" "$out/LIZENZ.txt"
    ;;
  kicanvas)
    clone
    (cd "$src" && npm ci --no-audit --no-fund && node scripts/build.js)
    mkdir -p "$out/images"
    cp "$src/build/kicanvas.js" "$out/"
    cp "$src/docs/docs/images/"* "$out/images/"
    cp "$src/debug/style.css" "$out/style.css" 2>/dev/null || true
    cat > "$out/index.html" <<'HTML'
<!doctype html>
<html lang="de">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>KiCanvas – KiCad-Dateien ansehen</title>
<link rel="icon" href="images/kicanvas.png">
<style>html,body{margin:0;height:100%;background:#1e1e2e}kc-kicanvas-shell{display:block;height:100vh}</style>
</head>
<body>
<kc-kicanvas-shell></kc-kicanvas-shell>
<script type="module" src="kicanvas.js"></script>
</body>
</html>
HTML
    cp "$src/LICENSE.md" "$out/LIZENZ.txt"
    ;;
  wavedrom)
    clone
    cp -r "$src/." "$out/"
    rm -rf "$out/.git" "$out/.github" "$out/CNAME" "$out/test" "$out/bin" "$out/node_modules"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  mermaid)
    clone
    (cd "$src" && npx -y pnpm@10 install --frozen-lockfile --config.engine-strict=false && MERMAID_BASE_PATH="${base%/}" MERMAID_RENDERER_URL=https://mermaid.ink MERMAID_KROKI_RENDERER_URL=https://kroki.io MERMAID_DOCS_URL=https://mermaid.js.org npx -y pnpm@10 run build)
    cp -r "$src/docs/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  minipaint)
    clone
    cp -r "$src/index.html" "$src/dist" "$src/images" "$out/"
    [ -d "$src/examples" ] && cp -r "$src/examples" "$out/"
    find "$out/dist" -name '*.map' -delete
    cp "$src/MIT-LICENSE.txt" "$out/LIZENZ.txt"
    ;;
  audiomass)
    clone
    cp -r "$src/src/." "$out/"
    rm -f "$out"/audiomass-server.* "$out/audiomass.appcache"
    cat "$src/LICENSE" "$src/THIRD_PARTY_NOTICES.md" > "$out/LIZENZ.txt"
    ;;
  serial)
    clone
    (cd "$src" && npm ci --no-audit --no-fund && npx vite build)
    cp -r "$src/dist/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  esptool)
    clone
    cp -r "$src/." "$out/"
    rm -rf "$out/.git" "$out/.github"
    cp "$src/license.md" "$out/LIZENZ.txt"
    ;;
  hat-sh)
    clone
    # Next.js-Export in den Unterordner
    sed -i "s#trailingSlash: true,#trailingSlash: true,\n  basePath: '${base%/}',#" "$src/next.config.js"
    grep -q basePath "$src/next.config.js"
    # Feste Pfade (Bilder, Links) und den Download über den Service Worker auf den Unterordner umstellen
    grep -rlE "[\"'\`]/(assets/|about/|\"|')" "$src/src" "$src/pages" | xargs sed -i -E \
      -e "s#([\"'\`])/assets/#\1${base}assets/#g" -e "s#href=\"/about/#href=\"${base}about/#g" -e "s#href=\"/\"#href=\"${base}\"#g"
    sed -i 's#self.location.origin + "/file"#self.registration.scope + "file"#' "$src/service-worker/config.js"
    grep -q 'registration.scope' "$src/service-worker/config.js"
    (cd "$src" && npm ci --no-audit --no-fund --legacy-peer-deps && NODE_OPTIONS=--openssl-legacy-provider NEXT_TELEMETRY_DISABLED=1 npm run build)
    cp -r "$src/out/." "$out/"
    cp "$src/LICENSE" "$out/LIZENZ.txt"
    ;;
  numbat)
    clone
    rustup target add wasm32-unknown-unknown >/dev/null
    (cd "$src/numbat-wasm" && RUSTFLAGS='--cfg getrandom_backend="wasm_js"' npx -y wasm-pack@0.13.1 build --target=web --out-dir=www/pkg)
    cp -r "$src/numbat-wasm/www/." "$out/"
    rm -f "$out/pkg/.gitignore"
    cat "$src/LICENSE-MIT" > "$out/LIZENZ.txt"; printf '\n\n----- oder -----\n\n' >> "$out/LIZENZ.txt"; cat "$src/LICENSE-APACHE" >> "$out/LIZENZ.txt"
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
