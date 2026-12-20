#!/usr/bin/env bash
# install.sh - instalacao segura das dependencias do pet virtual e do cursor fantasma.
#
# IMPORTANTE: este script NAO executa "apt autoremove" nem "apt purge" em dependencias.
# Remover pacotes e dependencias antes de reinstalar pode remover pacotes que DEPENDEM
# dos alvos e quebrar o sistema. A "instalacao limpa" aqui e feita com
# "apt-get install --reinstall", que reinstala so o pacote-alvo sem tocar nas dependencias.
#
# O que ele faz:
#   1) backup de tudo que ja existe (pacotes instalados, automaticos/obsoletos e status
#      de cada pacote-alvo com sua utilidade pratica) - nada e removido no backup;
#   2) simulacao (apt-get -s) de cada pacote, pacote por pacote;
#   3) instalacao ou reinstalacao limpa de cada pacote;
#   4) teste modulo por modulo (comando, versao ou import) e um "hello world" gerado na hora;
#   5) logs por etapa em pastas, incluindo uma pasta so para warnings que passaram;
#   6) no final, um HOW TO com echo explicando como iniciar via CLI e os argumentos.
#
# Uso:
#   ./install.sh              # instalacao real (usa sudo se necessario)
#   DRY_RUN=1 ./install.sh    # so simula e gera logs, sem instalar nada
#   SKIP_UPDATE=1 ./install.sh# pula "apt-get update"
#   INSTALL_PETS=1 ./install.sh# tambem instala oneko e xpenguins via apt-get
#   NARRATIVA=0 ./install.sh  # pula a narrativa padrao de 15 minutos
#   PULAR_NARRATIVA=1 ./install.sh # mesma coisa
#   DURACAO_NARRATIVA=30 ./install.sh # narrativa curta para testes
#   INICIAR_PETS=0 ./install.sh# nao inicia os pets no final
#   LOG_ROOT=/caminho ./install.sh

set -euo pipefail

DRY_RUN="${DRY_RUN:-0}"
SKIP_UPDATE="${SKIP_UPDATE:-0}"
NARRATIVA="${NARRATIVA:-1}"
DURACAO_NARRATIVA="${DURACAO_NARRATIVA:-900}"
INICIAR_PETS="${INICIAR_PETS:-1}"
LOG_ROOT="${LOG_ROOT:-$HOME/install_logs/$(date +%Y%m%d_%H%M%S)}"

C_CYAN='\033[1;36m'
C_GREEN='\033[1;32m'
C_YELLOW='\033[1;33m'
C_RED='\033[1;31m'
C_RESET='\033[0m'

say()  { printf '%b\n' "$*"; }
ok()   { say "${C_GREEN}[OK]${C_RESET} $*"; }
warn() {
    say "${C_YELLOW}[WARN]${C_RESET} $*"
    printf '%s\n' "$*" >> "$LOG_ROOT/warnings/geral.log"
}
fail() { say "${C_RED}[ERRO]${C_RESET} $*" >&2; }

bar() {
    local atual=$1 total=$2 label=$3 pct preenchido i barra=""
    pct=$(( atual * 100 / total ))
    preenchido=$(( pct / 10 ))
    for (( i = 0; i < 10; i++ )); do
        if (( i < preenchido )); then barra+="#"; else barra+="-"; fi
    done
    printf '\r%b[%s]%b %3d%% %s' "$C_CYAN" "$barra" "$C_RESET" "$pct" "$label"
}

if [[ $EUID -eq 0 ]]; then
    SUDO=()
elif sudo -n true 2>/dev/null; then
    SUDO=(sudo -n)
else
    SUDO=(sudo)
fi

for d in backup simulacao instalacao testes warnings; do
    mkdir -p "$LOG_ROOT/$d"
done
: > "$LOG_ROOT/warnings/geral.log"

declare -A UTILS=(
    [imagemagick]="Gera frames PNG e o GIF animado do cursor fantasma"
    [python3-tk]="Interface grafica do pet virtual"
    [tesseract-ocr]="OCR da leitura da tela do pet"
    [pulseaudio-utils]="parec/pactl para gravar a saida de audio do sistema"
)
PACKAGES=(imagemagick python3-tk tesseract-ocr pulseaudio-utils)

if [[ "${INSTALL_PETS:-0}" == "1" ]]; then
    PACKAGES+=(oneko xpenguins)
    UTILS[oneko]="Gato classico que persegue o cursor (X11; apt/apt-get)"
    UTILS[xpenguins]="Pinguins que caminham pelas janelas (X11; apt/apt-get)"
fi

test_package() {
    case "$1" in
        imagemagick)
            command -v convert >/dev/null && convert -version | head -1
            ;;
        python3-tk)
            python3 -c "import tkinter; print('tkinter importado')"
            ;;
        tesseract-ocr)
            command -v tesseract >/dev/null && tesseract --version | head -1
            ;;
        pulseaudio-utils)
            command -v parec >/dev/null && command -v pactl >/dev/null && echo "parec e pactl presentes"
            ;;
        oneko)
            if command -v oneko >/dev/null 2>&1 || [[ -x /usr/games/oneko ]]; then
                echo "oneko presente (nao iniciado para nao mover o cursor real)"
            else
                return 1
            fi
            ;;
        xpenguins)
            command -v xpenguins >/dev/null && echo "xpenguins presente (nao iniciado para nao abrir janela grafica)"
            ;;
        *)
            return 1
            ;;
    esac
}

NARRATIVA_TEXTO="$(cat <<'EOF'
=== TRANSMISSÃO DO WORKSPACE 1 ===

Na fase inicial do projeto, os pacotes são preparados um a um. Cada pacote recebe
seu próprio registro de simulação, instalação e teste. Nada é removido durante o
backup; apenas é guardado para consulta posterior.

Os pets virtuais são personagens fictícios deste projeto. Quando instalados,
eles podem ser iniciados no final, em uma sessão gráfica disponível. Este texto
é parte de uma narrativa opcional e pode ser pulado a qualquer momento.

Nenhum pet virtual foi ferido ou maltratado durante a fase do projeto;
utilizamos somente cobaias fictícias e virtuais!!!

Durante esta fase não há instalação de novos pacotes. Só são exibidos a narrativa,
a barra de progresso e o timer regressivo. Ao final, os pets já instalados
podem ser iniciados, se houver display gráfico e se INICIAR_PETS estiver ativo.

Fim da transmissão do workspace 1.
EOF
)"

narrativa() {
    [[ "$NARRATIVA" == "1" && "${PULAR_NARRATIVA:-0}" != "1" ]] || return 0
    local dur="$DURACAO_NARRATIVA"
    [[ "$dur" =~ ^[0-9]+$ ]] || dur=900
    (( dur > 0 )) || return 0

    say "${C_CYAN}=== NARRATIVA (duração: ${dur}s) ===${C_RESET}"
    printf '%s\n' "$NARRATIVA_TEXTO" | tee "$LOG_ROOT/narrativa.txt"

    local inicio=$SECONDS decorrido restante
    while true; do
        decorrido=$(( SECONDS - inicio ))
        if (( decorrido >= dur )); then
            break
        fi
        restante=$(( dur - decorrido ))
        bar "$decorrido" "$dur" "narrativa: faltam ${restante}s"
        sleep 1
    done
    printf '\n'
    ok "Narrativa concluída"
}

iniciar_pets() {
    [[ "${INSTALL_PETS:-0}" == "1" && "$INICIAR_PETS" == "1" ]] || return 0
    if [[ -z "${DISPLAY:-}" && -z "${WAYLAND_DISPLAY:-}" ]]; then
        warn "Pets não iniciados: sessão gráfica não detectada (DISPLAY/WAYLAND_DISPLAY ausente)."
        return 0
    fi

    local oneko_bin=""
    if command -v oneko >/dev/null 2>&1; then
        oneko_bin=$(command -v oneko)
    elif [[ -x /usr/games/oneko ]]; then
        oneko_bin=/usr/games/oneko
    fi

    if [[ -n "$oneko_bin" ]]; then
        nohup "$oneko_bin" >/dev/null 2>&1 &
        ok "oneko iniciado"
    else
        warn "oneko não encontrado para iniciar"
    fi

    if command -v xpenguins >/dev/null 2>&1; then
        nohup xpenguins >/dev/null 2>&1 &
        ok "xpenguins iniciado"
    else
        warn "xpenguins não encontrado para iniciar"
    fi
}

say "${C_CYAN}=== Backup (nada e removido) ===${C_RESET}"
dpkg --get-selections > "$LOG_ROOT/backup/pacotes_instalados.txt"
if command -v apt-mark >/dev/null 2>&1; then
    apt-mark showauto > "$LOG_ROOT/backup/pacotes_automaticos_obsoletos.txt" 2>/dev/null || true
fi
echo "pacote;status;utilidade_pratica" > "$LOG_ROOT/backup/resumo.csv"
for pkg in "${PACKAGES[@]}"; do
    if dpkg -s "$pkg" >/dev/null 2>&1; then
        status="instalado"
    else
        status="nao_instalado"
    fi
    echo "$pkg;$status;${UTILS[$pkg]}" >> "$LOG_ROOT/backup/resumo.csv"
done
ok "Backup em $LOG_ROOT/backup (inclui lista de automaticos/obsoletos, so para consulta)"

if [[ "$DRY_RUN" != "1" && "$SKIP_UPDATE" != "1" ]]; then
    if ! "${SUDO[@]}" apt-get update > "$LOG_ROOT/simulacao/apt_update.log" 2>&1; then
        warn "apt-get update falhou; continuando com as listas atuais"
    fi
fi

cat > "$LOG_ROOT/testes/hello_world.py" <<'EOF'
print("hello world")
EOF

total=${#PACKAGES[@]}
i=0
for pkg in "${PACKAGES[@]}"; do
    i=$(( i + 1 ))
    bar "$i" "$total" "pacote: $pkg"

    if ! "${SUDO[@]}" apt-get -s install "$pkg" > "$LOG_ROOT/simulacao/$pkg.log" 2>&1; then
        warn "simulacao de $pkg falhou (ver simulacao/$pkg.log)"
    fi

    if [[ "$DRY_RUN" == "1" ]]; then
        echo "DRY_RUN: simulacao de $pkg registrada, instalacao pulada." \
            >> "$LOG_ROOT/instalacao/$pkg.log"
        continue
    fi

    if dpkg -s "$pkg" >/dev/null 2>&1; then
        REINSTALL=(--reinstall)
    else
        REINSTALL=()
    fi

    if ! "${SUDO[@]}" apt-get install -y "${REINSTALL[@]}" "$pkg" \
        > "$LOG_ROOT/instalacao/$pkg.log" 2>&1; then
        fail "falha ao instalar $pkg (ver instalacao/$pkg.log)"
        continue
    fi

    if grep -iE 'warning|err' "$LOG_ROOT/instalacao/$pkg.log" \
        > "$LOG_ROOT/warnings/$pkg.log" 2>/dev/null; then
        warn "warnings durante $pkg (funcionou; confira warnings/$pkg.log)"
    fi

    if test_package "$pkg" > "$LOG_ROOT/testes/$pkg.log" 2>&1; then
        ok "$pkg instalado e testado"
    else
        warn "$pkg instalado, mas o teste falhou (ver testes/$pkg.log)"
    fi
done
printf '\n'

if [[ "$DRY_RUN" != "1" ]]; then
    if python3 "$LOG_ROOT/testes/hello_world.py" > "$LOG_ROOT/testes/hello_world.log" 2>&1; then
        ok "hello world gerado na hora e executado: $(cat "$LOG_ROOT/testes/hello_world.log")"
    else
        warn "hello world falhou (ver testes/hello_world.log)"
    fi
fi

narrativa
iniciar_pets

say ""
say "${C_CYAN}=== HOW TO (inicializacao via CLI) ===${C_RESET}"
say "Cursor fantasma autonomo:"
say "  bash ghost_autonomous.sh"
say "  Argumentos/variaveis: FRAME_LIMIT, DELAY, CLICK_PERIOD, SCREEN_W, SCREEN_H,"
say "                        FRAME_DIR, OUTPUT_GIF, TRAJECTORY_LOG"
say "  Teste rapido: ./test_ghost_autonomous.sh"
if [[ "${INSTALL_PETS:-0}" == "1" ]]; then
    say "Pets clasicos instalados via apt-get:"
    say "  oneko      -> comando: oneko (ou /usr/games/oneko se /usr/games nao estiver no PATH)"
    say "               opcoes: -dog, -tora, -sakura; X11"
    say "  xpenguins  -> comando: xpenguins (X11)"
fi
say "Pet virtual (Python + Tkinter):"
say "  python3 pet_virtual.py"
say "  Argumentos: --modo passear|seguir  --notas ARQ  --diario ARQ"
say "              --sem-tela  --sem-audio  --sem-frases"
say "Logs desta instalacao: $LOG_ROOT"
say "  backup/     estado anterior dos pacotes (nada removido)"
say "  simulacao/  saida do apt-get -s de cada pacote"
say "  instalacao/ log de cada instalacao/reinstalacao"
say "  testes/     resultado do teste modulo por modulo e do hello world"
say "  warnings/   warnings que passaram, para conferencias depois"
