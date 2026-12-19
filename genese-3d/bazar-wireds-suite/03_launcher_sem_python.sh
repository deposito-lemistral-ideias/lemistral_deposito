#!/usr/bin/env bash
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

open_isolated() {
  local file="$1" b
  if [ ! -f "$file" ]; then
    echo "Arquivo nao encontrado: $file"
    return 1
  fi
  for b in surf epiphany falkon qutebrowser luakit; do
    if command -v "$b" >/dev/null 2>&1; then
      echo "Abrindo com $b..."
      "$b" "file://$file" >/dev/null 2>&1 &
      return 0
    fi
  done
  for b in chromium chromium-browser google-chrome brave-browser; do
    if command -v "$b" >/dev/null 2>&1; then
      echo "Abrindo com $b (modo app)..."
      "$b" --app="file://$file" >/dev/null 2>&1 &
      return 0
    fi
  done
  echo "Nenhum backend leve encontrado. Instale epiphany, surf ou Chromium."
  echo "O Firefox nao sera usado como fallback, para manter a premissa de leveza."
  return 1
}

echo "=== LAUNCHER SEM PYTHON ==="
echo "1) bazar-digital.html"
echo "2) indice-projetos.html"
echo "3) wireds-lab.html"
printf 'Escolha [1-3]: '
read -r opt || opt=""
case "$opt" in
  1) open_isolated "$SCRIPT_DIR/bazar-digital.html" ;;
  2) open_isolated "$SCRIPT_DIR/indice-projetos.html" ;;
  3) open_isolated "$SCRIPT_DIR/wireds-lab.html" ;;
  *) echo "Opcao invalida."; exit 1 ;;
esac
