#!/usr/bin/env bash
# Prepara GuppyLog en un simulador de Expo en la nube para que un agente lo pruebe.
#
#   scripts/qa-cloud.sh check                 ¿Tu cuenta tiene acceso a Expo Simulators?
#   scripts/qa-cloud.sh build  ios|android    Compila (o reutiliza) la build de simulador
#   scripts/qa-cloud.sh start  ios|android    Abre una sesión, instala la build y abre la app
#   scripts/qa-cloud.sh shot   <archivo.png>  Captura de pantalla
#   scripts/qa-cloud.sh stop                  Cierra la sesión (¡siempre al terminar!)
#
# Requiere estar logueado (`npx eas-cli@latest login`) o tener EXPO_TOKEN en el entorno.
set -euo pipefail
cd "$(dirname "$0")/.."

EAS="npx --yes eas-cli@latest"
AD="npx agent-device@latest"
APP_ID="com.rickmujica.guppylog"
PROFILE="simulator"
OUT="agent-output"
mkdir -p "$OUT"

platform() {
  case "${1:-}" in ios|android) echo "$1" ;; *) echo "Indica la plataforma: ios o android" >&2; exit 1 ;; esac
}

# URL del artefacto de la build de simulador más reciente que coincide con el código actual.
latest_artifact() {
  local p=$1 fp
  fp=$($EAS fingerprint:generate --platform "$p" --json --non-interactive 2>/dev/null | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{console.log(JSON.parse(s).hash||"")}catch{console.log("")}})')
  $EAS build:list --platform "$p" --build-profile "$PROFILE" --status finished --limit 20 --json --non-interactive 2>/dev/null |
    FP="$fp" node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{const b=JSON.parse(s||"[]");const m=b.find(x=>process.env.FP&&x.fingerprintHash===process.env.FP);console.log(m?.artifacts?.buildUrl||m?.artifacts?.applicationArchiveUrl||"")})'
}

case "${1:-}" in
  check)
    $EAS simulator:availability --json
    ;;
  build)
    p=$(platform "${2:-}")
    url=$(latest_artifact "$p" || true)
    if [ -n "$url" ]; then echo "Reutilizo la build que coincide con el código actual: $url"; echo "$url" > "$OUT/build-$p.url"; exit 0; fi
    $EAS build --platform "$p" --profile "$PROFILE" --non-interactive --json --wait > "$OUT/build-$p.json"
    node -e 'const b=JSON.parse(require("fs").readFileSync(process.argv[1]))[0];console.log(b.artifacts.buildUrl||b.artifacts.applicationArchiveUrl)' "$OUT/build-$p.json" > "$OUT/build-$p.url"
    echo "Build lista: $(cat "$OUT/build-$p.url")"
    ;;
  start)
    p=$(platform "${2:-}")
    [ -s "$OUT/build-$p.url" ] || { echo "Primero corre: scripts/qa-cloud.sh build $p" >&2; exit 1; }
    printf '# managed by eas-cli\n' > .env.eas-simulator
    $EAS simulator:start --platform "$p" --type agent-device --non-interactive \
      --name "GuppyLog QA $p" --max-duration-minutes 30 --max-idle-time-minutes 10
    $EAS simulator:exec $AD install-from-source "$(cat "$OUT/build-$p.url")" --platform "$p"
    $EAS simulator:exec $AD open "$APP_ID" --platform "$p"
    echo "Sesión lista. El agente puede seguir con: $EAS simulator:exec $AD snapshot -i"
    ;;
  shot)
    $EAS simulator:exec $AD screenshot "${2:-$OUT/shot.png}"
    ;;
  stop)
    $EAS simulator:stop || true
    printf '# managed by eas-cli\n' > .env.eas-simulator
    ;;
  *)
    sed -n '2,10p' "$0"; exit 1 ;;
esac
