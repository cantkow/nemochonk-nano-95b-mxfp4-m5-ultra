#!/bin/zsh
set -euo pipefail

ACTION="${1:?usage: serve_target.sh <up|down|status|foreground> [port]}"
PORT="${2:-8888}"

TF_BIN="${TF_BIN:-$HOME/github/TensorFold-nemochonk/zig-out/native/bin/tensorfold-native}"
MODEL="${MODEL:-$HOME/models/NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL}"
NAME="${NAME:-NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL}"
ALIAS="${ALIAS:-Mistral-5-Nano-NemoChonk}"
BIND_HOST="${BIND_HOST:-0.0.0.0}"
CONTEXT="${CONTEXT:-1048576}"
PROMPT_CACHE_GIB="${PROMPT_CACHE_GIB:-16}"
MAX_TOKENS="${MAX_TOKENS:-32768}"
KEEP_WARM="${KEEP_WARM:-86400}"
PARALLEL="${PARALLEL:-1}"
VISION="${VISION:-1}"
VISION_URLS="${VISION_URLS:-0}"
HEALTH_TIMEOUT="${HEALTH_TIMEOUT:-300}"

STATE_DIR="${STATE_DIR:-$HOME/.cache/tensorfold-nemochonk}"
mkdir -p "$STATE_DIR"
PIDFILE="${PIDFILE:-$STATE_DIR/server.pid}"
LOGFILE="${LOGFILE:-$STATE_DIR/server.log}"

build_args() {
  SERVE_ARGS=(
    serve "$MODEL"
    --name "$NAME"
    --host "$BIND_HOST"
    --port "$PORT"
    --parallel "$PARALLEL"
    --context "$CONTEXT"
    --max-tokens "$MAX_TOKENS"
    --temperature 1.0
    --top-p 1.0
    --min-p 0.005
    --no-thinking
    --keep-warm "$KEEP_WARM"
    --dashboard
    --no-update-check
  )
  if [ -n "$PROMPT_CACHE_GIB" ]; then
    SERVE_ARGS+=(--prompt-cache-gib "$PROMPT_CACHE_GIB")
  fi
  if [ -n "$ALIAS" ]; then
    SERVE_ARGS+=(--alias "$ALIAS")
  fi
  if [ "$VISION" = "1" ]; then
    SERVE_ARGS+=(--vision)
    if [ "$VISION_URLS" = "1" ]; then
      SERVE_ARGS+=(--vision-urls)
    fi
  fi

  ENV_ARGS=(
    "TF_M5_Q4=${TF_M5_Q4:-1}"
    "TF_M5_DRAFT_VOCAB=${TF_M5_DRAFT_VOCAB:-65536}"
    "TF_METAL4_SPIN_US=${TF_METAL4_SPIN_US:-2000}"
    "TF_ADAPTIVE_DEPTH=${TF_ADAPTIVE_DEPTH:-1}"
    "TF_INDEXED_SUFFIX=${TF_INDEXED_SUFFIX:-1}"
    "TF_SUFFIX_VOTE=${TF_SUFFIX_VOTE:-1}"
    "TENSORFOLD_NO_UPDATE_CHECK=1"
  )
  if [ -n "${TF_M5_Q8:-}" ]; then
    ENV_ARGS+=("TF_M5_Q8=$TF_M5_Q8")
  fi
  if [ -n "${TF_M5_IK_Q8:-}" ]; then
    ENV_ARGS+=("TF_M5_IK_Q8=$TF_M5_IK_Q8")
  fi
  if [ -n "${TENSORFOLD_API_KEY:-}" ]; then
    ENV_ARGS+=("TENSORFOLD_API_KEY=$TENSORFOLD_API_KEY")
  fi
  if [ -n "${TENSORFOLD_LIBTURBOJPEG:-}" ]; then
    ENV_ARGS+=("TENSORFOLD_LIBTURBOJPEG=$TENSORFOLD_LIBTURBOJPEG")
  fi
}

case "$ACTION" in
  foreground)
    build_args
    exec env "${ENV_ARGS[@]}" /usr/bin/caffeinate -i -s "$TF_BIN" "${SERVE_ARGS[@]}"
    ;;
  up)
    if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
      echo "$NAME already running (PID $(cat "$PIDFILE"))"
      exit 0
    fi
    build_args
    nohup env "${ENV_ARGS[@]}" /usr/bin/caffeinate -i -s "$TF_BIN" "${SERVE_ARGS[@]}" \
      > "$LOGFILE" 2>&1 < /dev/null &
    echo $! > "$PIDFILE"
    for i in $(seq 1 "$HEALTH_TIMEOUT"); do
      if curl -sf -m 2 "http://127.0.0.1:${PORT}/health" >/dev/null; then
        echo "$NAME ready on ${BIND_HOST}:${PORT} in ${i}s (PID $(cat "$PIDFILE"))"
        exit 0
      fi
      if ! kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
        echo "$NAME exited early:" >&2
        tail -n 30 "$LOGFILE" >&2
        exit 1
      fi
      sleep 1
    done
    echo "$NAME timed out waiting for health on :${PORT}" >&2
    exit 1
    ;;
  down)
    if [ -f "$PIDFILE" ]; then
      PID="$(cat "$PIDFILE")"
      if kill -0 "$PID" 2>/dev/null; then
        pkill -P "$PID" 2>/dev/null || true
        kill "$PID" 2>/dev/null || true
        for i in $(seq 1 30); do
          kill -0 "$PID" 2>/dev/null || break
          sleep 0.5
        done
        pkill -9 -P "$PID" 2>/dev/null || true
        kill -9 "$PID" 2>/dev/null || true
      fi
      rm -f "$PIDFILE"
    fi
    echo "$NAME stopped"
    ;;
  status)
    curl -sf -m 2 "http://127.0.0.1:${PORT}/health" && echo ""
    if [ -n "${TENSORFOLD_API_KEY:-}" ]; then
      curl -sf -m 2 -H "Authorization: Bearer ${TENSORFOLD_API_KEY}" "http://127.0.0.1:${PORT}/v1/models" && echo ""
    else
      curl -sf -m 2 "http://127.0.0.1:${PORT}/v1/models" && echo ""
    fi
    ;;
  *)
    echo "Unknown action: $ACTION" >&2
    exit 1
    ;;
esac
