#!/usr/bin/env bash
# ghost_autonomous.sh - "segundo cursor" autonomo para Linux.
#
# Inspiração no conceito de Multi-Pointer X (segundo cursor), mas SEM pessoa:
# um cursor fantasma vaga sozinho pela area de trabalho, as vezes pausa
# ("hover") antecipando um clique e depois simula o clique com um anel vermelho.
# No final (ou com CTRL+C) gera um GIF animado do trajeto, para testar a
# animacao que se move sozinha.
#
# Dependencia: ImageMagick (comando `convert`).
#   sudo apt install imagemagick
#
# Uso simples:
#   ./ghost_autonomous.sh
#   FRAME_LIMIT=300 ./ghost_autonomous.sh     # mais frames antes de compilar
#   CLICK_PERIOD=10 ./ghost_autonomous.sh     # cliques mais frequentes
#
# Variaveis de configuracao (ambiente):
#   FRAME_LIMIT   frames antes de compilar o GIF (padrao: 150)
#   DELAY         segundos entre frames (padrao: 0.08)
#   CLICK_PERIOD  chance de antecipar clique a cada frame (padrao: 45)
#   SCREEN_W/H    resolucao da tela (detecta via xrandr, padrao 1920x1080)
#   FRAME_DIR     diretorio dos frames PNG (padrao: /tmp/ghost_autonomo_frames)
#   OUTPUT_GIF    GIF final (padrao: /tmp/fantasma_autonomo.gif)
#   TRAJECTORY_LOG log do trajeto e dos cliques (padrao: /tmp/ghost_autonomo.log)

set -euo pipefail

FRAME_DIR="${FRAME_DIR:-/tmp/ghost_autonomo_frames}"
OUTPUT_GIF="${OUTPUT_GIF:-/tmp/fantasma_autonomo.gif}"
TRAJECTORY_LOG="${TRAJECTORY_LOG:-/tmp/ghost_autonomo.log}"
FRAME_LIMIT="${FRAME_LIMIT:-150}"
DELAY="${DELAY:-0.08}"
CLICK_PERIOD="${CLICK_PERIOD:-45}"
GRID_W=400
GRID_H=300
CURSOR_SCALE=2
HOVER_FRAMES=4
CLICK_FRAMES=6

[[ "$FRAME_LIMIT" =~ ^[1-9][0-9]*$ ]] || FRAME_LIMIT=150
[[ "$CLICK_PERIOD" =~ ^[1-9][0-9]*$ ]] || CLICK_PERIOD=45

if ! command -v convert >/dev/null 2>&1; then
    echo "ERRO: ImageMagick ('convert') nao encontrado." >&2
    echo "Instale com: sudo apt install imagemagick" >&2
    exit 1
fi

if [[ -z "${SCREEN_W:-}" || -z "${SCREEN_H:-}" ]]; then
    if command -v xrandr >/dev/null 2>&1; then
        RES=$(xrandr | awk '/\*/ {print $1; exit}')
        SCREEN_W="${RES%x*}"
        SCREEN_H="${RES#*x}"
    fi
fi
SCREEN_W="${SCREEN_W:-1920}"
SCREEN_H="${SCREEN_H:-1080}"
[[ "$SCREEN_W" =~ ^[0-9]+$ ]] || SCREEN_W=1920
[[ "$SCREEN_H" =~ ^[0-9]+$ ]] || SCREEN_H=1080

MAX_X=$(( SCREEN_W > 40 ? SCREEN_W - 40 : 1 ))
MAX_Y=$(( SCREEN_H > 40 ? SCREEN_H - 40 : 1 ))

compile_gif() {
    trap - INT TERM EXIT
    if compgen -G "$FRAME_DIR/frame_*.png" >/dev/null; then
        convert -delay 10 -loop 0 "$FRAME_DIR"/frame_*.png "$OUTPUT_GIF"
        echo "GIF animado gerado em: $OUTPUT_GIF"
        echo "Assista com: xdg-open \"$OUTPUT_GIF\""
    else
        echo "Nenhum frame foi gerado." >&2
    fi
    exit 0
}
trap compile_gif INT TERM EXIT

new_target() {
    TARGET_X=$(( RANDOM % MAX_X + 20 ))
    TARGET_Y=$(( RANDOM % MAX_Y + 20 ))
}

rm -rf "$FRAME_DIR"
mkdir -p "$FRAME_DIR"
: > "$TRAJECTORY_LOG"

GHOST_X=100
GHOST_Y=100
HOVER=0
CLICK=0
FRAME_COUNT=0
new_target

echo "Cursor fantasma vagando sozinho. CTRL+C compila o GIF na hora."
echo "Frames: $FRAME_DIR | GIF: $OUTPUT_GIF | Log: $TRAJECTORY_LOG"

while true; do
    if (( HOVER > 0 )); then
        HOVER=$(( HOVER - 1 ))
        STATE="hover (antecipando clique)"
        if (( HOVER == 0 )); then
            CLICK=$CLICK_FRAMES
        fi
    elif (( CLICK > 0 )); then
        CLICK=$(( CLICK - 1 ))
        STATE="CLIQUE"
    else
        DX=$(( TARGET_X - GHOST_X ))
        DY=$(( TARGET_Y - GHOST_Y ))
        GHOST_X=$(( GHOST_X + DX / 6 ))
        GHOST_Y=$(( GHOST_Y + DY / 6 ))
        if (( DX * DX + DY * DY < 900 )); then
            new_target
        fi
        STATE="vagando"
        if (( RANDOM % CLICK_PERIOD == 0 )); then
            HOVER=$HOVER_FRAMES
            STATE="hover (antecipando clique)"
        fi
    fi

    GX=$(( GHOST_X * GRID_W / SCREEN_W ))
    GY=$(( GHOST_Y * GRID_H / SCREEN_H ))
    S=$CURSOR_SCALE
    POLY="$GX,$GY $GX,$((GY + 12 * S)) $((GX + 3 * S)),$((GY + 9 * S)) $((GX + 5 * S)),$((GY + 15 * S)) $((GX + 7 * S)),$((GY + 14 * S)) $((GX + 5 * S)),$((GY + 9 * S)) $((GX + 9 * S)),$((GY + 9 * S))"

    COLOR=cyan
    if [[ "$STATE" == hover* ]]; then
        COLOR=yellow
    fi

    FRAME_NAME=$(printf "%s/frame_%04d.png" "$FRAME_DIR" "$FRAME_COUNT")
    ARGS=(-size "${GRID_W}x${GRID_H}" canvas:black -fill "$COLOR" -stroke black -draw "polygon $POLY")
    if [[ "$STATE" == "CLIQUE" ]]; then
        CCX=$(( GX + 4 * S ))
        CCY=$(( GY + 4 * S ))
        ARGS+=(-fill none -stroke red -strokewidth 2 -draw "circle $CCX,$CCY $((CCX + 10)),$CCY")
    fi
    ARGS+=("$FRAME_NAME")
    convert "${ARGS[@]}"

    echo "$(date +%H:%M:%S) frame=$FRAME_COUNT pos=$GHOST_X,$GHOST_Y $STATE" >> "$TRAJECTORY_LOG"
    FRAME_COUNT=$(( FRAME_COUNT + 1 ))

    if (( FRAME_COUNT >= FRAME_LIMIT )); then
        compile_gif
    fi
    sleep "$DELAY"
done
