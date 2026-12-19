#!/usr/bin/env bash
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CSV="$SCRIPT_DIR/cadastro.csv"
FAQ="$SCRIPT_DIR/FAQ_GERADO.md"
ONLY_FAQ=0
[ "${1:-}" = "--faq" ] && ONLY_FAQ=1

detect_manager() {
  if command -v apt-get >/dev/null 2>&1; then echo apt
  elif command -v dnf >/dev/null 2>&1; then echo dnf
  elif command -v pacman >/dev/null 2>&1; then echo pacman
  elif command -v zypper >/dev/null 2>&1; then echo zypper
  elif command -v apk >/dev/null 2>&1; then echo apk
  else echo none
  fi
}

show_packages() {
  case "$1" in
    apt) echo "Pacote sugerido: epiphany-browser (navegador leve WebKitGTK para janela isolada)." ;;
    dnf) echo "Pacote sugerido: epiphany (navegador leve WebKitGTK para janela isolada)." ;;
    pacman) echo "Pacote sugerido: epiphany (navegador leve WebKitGTK para janela isolada)." ;;
    zypper) echo "Pacote sugerido: epiphany (navegador leve WebKitGTK para janela isolada)." ;;
    apk) echo "Pacote sugerido: epiphany (navegador leve WebKitGTK para janela isolada)." ;;
    *) echo "Nenhum gerenciador de pacotes detectado. Instalacao de backend sera manual." ;;
  esac
}

install_packages() {
  local manager="$1" resp
  printf '\nDeseja instalar o backend leve agora? [s/N] '
  read -r resp || resp="n"
  case "$resp" in
    s|S)
      case "$manager" in
        apt) sudo apt-get install -y epiphany-browser ;;
        dnf) sudo dnf install -y epiphany ;;
        pacman) sudo pacman -S --needed epiphany ;;
        zypper) sudo zypper install -y epiphany ;;
        apk) sudo apk add epiphany ;;
        *) echo "Sem gerenciador compativel. Instale manualmente." ;;
      esac
      ;;
    *) echo "Install pulado. Voce pode instalar o backend manualmente depois." ;;
  esac
}

generate_faq() {
  {
    echo "# FAQ Gerado — Bazar Wireds Suite"
    echo
    echo "## Perguntas frequentes gerais"
    echo "- Os scripts precisam de permissao de execucao: chmod +x ./*.sh (ou rode com bash nome.sh)."
    echo "- O launcher evita o Firefox: tenta surf, epiphany, falkon, qutebrowser, luakit ou Chromium --app."
    echo "- Se nenhum backend leve estiver instalado, instale um ou siga o modo manual do README."
    echo "- O bazar-digital.html usa Tailwind e Fonte Inter via CDN: sem internet o conteudo abre, mas o layout perde o estilo."
    echo "- Os nomes dos arquivos sao simples (sem acento ou espaco) para o launcher encontra-los sempre."
    echo
    echo "## Cadastros e tutoriais por pessoa"
    echo
    if [ -f "$CSV" ]; then
      tail -n +2 "$CSV" | while IFS=';' read -r nome projeto nivel frente contato; do
        [ -z "$nome" ] && continue
        echo "### $nome — $projeto"
        echo "- Nivel: $nivel | Frente: $frente"
        echo "- Tutorial: execute install.sh, preencha o cadastro CLI e abra o app pelo launcher 03."
        if [ -n "$contato" ]; then echo "- Contato registrado: $contato"; fi
        echo
      done
    else
      echo "_Nenhum cadastro encontrado. Rode 01_cadastro_cli.sh primeiro._"
      echo
    fi
  } > "$FAQ"
  echo "FAQ gerado em $FAQ"
}

manager="$(detect_manager)"
echo "=== INSTALADOR DE DEPENDENCIAS ==="
echo "Gerenciador detectado: $manager"
show_packages "$manager"
if [ "$ONLY_FAQ" -eq 0 ]; then
  install_packages "$manager"
fi
generate_faq
