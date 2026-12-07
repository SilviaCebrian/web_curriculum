#!/usr/bin/env bash
# Capturas de la web en varios anchos y pestañas con Chrome headless.
# Uso: tool/ui_screenshots.sh [carpeta_salida] [lang]
#   Requiere build previo: flutter build web --dart-define-from-file=emailjs.json --base-href /
# Salida: <carpeta>/<ancho>x<alto>_tab<N>_<lang>.png
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${1:-$ROOT/build/ui_review}"
LANG_CODE="${2:-es}"
PORT=8765
CHROME="${CHROME:-/c/Program Files/Google/Chrome/Application/chrome.exe}"

SIZES=("390x844" "768x1024" "1366x768" "1920x1080")
TABS=(0 1 2 3)

[ -f "$ROOT/build/web/index.html" ] || { echo "Falta build/web: compila antes"; exit 1; }
mkdir -p "$OUT"

python -m http.server "$PORT" --directory "$ROOT/build/web" >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null || true' EXIT
sleep 1

for size in "${SIZES[@]}"; do
  w="${size%x*}"; h="${size#*x}"
  for tab in "${TABS[@]}"; do
    file="$OUT/${size}_tab${tab}_${LANG_CODE}.png"
    "$CHROME" --headless=new --disable-gpu --hide-scrollbars \
      --lang="$LANG_CODE" --window-size="$w,$h" \
      --virtual-time-budget=15000 \
      --screenshot="$(cygpath -w "$file" 2>/dev/null || echo "$file")" \
      "http://localhost:$PORT/?tab=$tab" >/dev/null 2>&1 || echo "Fallo: $file"
    echo "$file"
  done
done
