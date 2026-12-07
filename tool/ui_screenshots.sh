#!/usr/bin/env bash
# Capturas de la web en varios anchos y pestañas con Chrome headless.
# Uso: tool/ui_screenshots.sh [carpeta_salida] [lang]
#   Requiere build previo:
#   MSYS_NO_PATHCONV=1 flutter build web --dart-define-from-file=emailjs.json --base-href /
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

# Chrome headless no baja de 500 px de ancho: la web se carga en un iframe del
# tamaño exacto y después se recorta la captura a ese ancho.
cat > "$ROOT/build/web/_frame.html" <<'HTML'
<!DOCTYPE html><html><body style="margin:0;background:#000">
<script>
const q = new URLSearchParams(location.search);
const f = document.createElement("iframe");
f.style.cssText = "border:0;display:block;width:" + q.get("w") + "px;height:" + q.get("h") + "px";
f.src = "/?tab=" + q.get("tab");
document.body.appendChild(f);
</script></body></html>
HTML

python -m http.server "$PORT" --directory "$ROOT/build/web" >/dev/null 2>&1 &
SERVER=$!
trap 'kill $SERVER 2>/dev/null || true' EXIT
sleep 1

for size in "${SIZES[@]}"; do
  w="${size%x*}"; h="${size#*x}"
  win_w=$(( w < 500 ? 500 : w ))
  for tab in "${TABS[@]}"; do
    file="$OUT/${size}_tab${tab}_${LANG_CODE}.png"
    "$CHROME" --headless=new --disable-gpu --hide-scrollbars \
      --lang="$LANG_CODE" --window-size="$win_w,$h" \
      --virtual-time-budget=15000 \
      --screenshot="$(cygpath -w "$file" 2>/dev/null || echo "$file")" \
      "http://localhost:$PORT/_frame.html?w=$w&h=$h&tab=$tab" >/dev/null 2>&1 || echo "Fallo: $file"
    if [ "$win_w" != "$w" ]; then
      python -c "import sys;from PIL import Image;i=Image.open(sys.argv[1]);i.crop((0,0,int(sys.argv[2]),i.height)).save(sys.argv[1])" "$(cygpath -w "$file" 2>/dev/null || echo "$file")" "$w"
    fi
    echo "$file"
  done
done
