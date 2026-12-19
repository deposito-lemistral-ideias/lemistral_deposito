#!/usr/bin/env bash
# test_ghost_autonomous.sh - teste rapido do cursor fantasma autonomo.
# Gera um GIF de 8 frames em um diretorio temporario e valida:
#   1) o GIF existe e tem 8 frames;
#   2) o log registra cliques simulados.
# Uso: ./test_ghost_autonomous.sh

set -euo pipefail
cd "$(dirname "$0")"

if ! command -v convert >/dev/null 2>&1 || ! command -v identify >/dev/null 2>&1; then
    echo "Dependencia ausente: instale ImageMagick (sudo apt install imagemagick)." >&2
    exit 1
fi

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

FRAME_LIMIT=8 DELAY=0.01 CLICK_PERIOD=2 \
FRAME_DIR="$TMP/frames" \
OUTPUT_GIF="$TMP/teste.gif" \
TRAJECTORY_LOG="$TMP/log.txt" \
bash ghost_autonomous.sh

FRAMES=$(identify "$TMP/teste.gif" | wc -l)
if [[ "$FRAMES" -ne 8 ]]; then
    echo "FALHOU: esperado 8 frames, gerado $FRAMES." >&2
    exit 1
fi
echo "OK: GIF animado com $FRAMES frames ($(identify -format '%wx%h' "$TMP/teste.gif[0]"))."

if grep -q "CLIQUE" "$TMP/log.txt"; then
    echo "OK: cliques simulados registrados no log."
else
    echo "FALHOU: nenhum clique simulado no log." >&2
    exit 1
fi

echo "Teste concluido com sucesso."
