--- Page 1 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...

gemini.google.com

# Google Gemini

7-10 minutos

Para estruturar esse sistema modular em Bash no Debian (XFCE), dividimos o projeto em scripts independentes que se comunicam através de arquivos temporários e logs (FIFO/Text files), permitindo que você acompanhe a coleta e execução em diferentes terminais usando `tail -f` e `cat`.

## Requisitos Prévios (Dependências)

Antes de rodar os scripts, instale as ferramentas necessárias para leitura de eventos, captura de tela e processamento de imagem:

Bash

sudo apt update

sudo apt install xdotool x11-utils imagemagick
gifsicle

## Arquivo 1: 1_mouse_tracker.sh (Rastreamento do Mouse)

*Função:* Monitora continuamente a posição e o estado de clique do ponteiro via `xdotool`, salvando os dados e emitindo um log contínuo.

Bash

#!/bin/bash

# 1_mouse_tracker.sh - Monitora coordenadas e
cliques do mouse

1 of 9

26/08/2026, 02:03

--- Page 2 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...

LOG_FILE="/tmp/mouse_tracker.log"
POSITION_FILE="/tmp/mouse_pos.txt"

echo "=== Iniciando Rastreamento do Mouse ===" >
"$LOG_FILE"

while true; do
  # Captura coordenadas atuais
  eval $(xdotool getmouselocation --shell)

  # Verifica estado dos botões (1 = Esquerdo)
  CLICK=$(xinput query-state $(xinput list --
name-only | grep -i -m 1 "mouse") 2>/dev/null |
grep "button\[1\]=down")

  IS_CLICKED="0"
  if [ -n "$CLICK" ]; then
    IS_CLICKED="1"
  fi

  # Grava posição atual para leitura em tempo
real por outros scripts
  echo "X=$X Y=$Y CLICK=$IS_CLICKED" >
"$POSITION_FILE"

  # Registra no log de histórico
  echo "$(date +%H:%M:%S) -> X:$X | Y:$Y |
Clique:$IS_CLICKED" >> "$LOG_FILE"

  sleep 0.05
done

2 of 9

26/08/2026, 02:03

--- Page 3 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...

**Prompt para rodar:** ./1_mouse_tracker.sh

**Prompt para visualizar:** tail -f /tmp/mouse_tracker.log

## Arquivo 2: 2_ghost_animator.sh (Lógica do Fantasma e Geração de GIF)

*Função:* Lê as coordenadas do tracker. Quando não há clique, o "fantasma" segue a trajetória do ponteiro. Quando ocorre um clique, o fantasma entra em modo "livre" navegando aleatoriamente pela tela. Compila as posições registradas em um GIF animado usando ImageMagick.

Bash

#!/bin/bash

# 2_ghost_animator.sh - Lógica do Fantasma e compilação do GIF

POS_FILE="/tmp/mouse_pos.txt"

TRAJECTORY_LOG="/tmp/ghost_trajectory.log"

FRAME_DIR="/tmp/ghost_frames"

mkdir -p "$FRAME_DIR"

rm -rf "$FRAME_DIR"/*

echo "=== Trajetória do Fantasma ===" >

"$TRAJECTORY_LOG"

# Resolução da tela via xrandr

SCREEN_RES=$(xrandr | grep '*' | awk '{print $1}' | head -n 1)

SCREEN_W=$(echo $SCREEN_RES | cut -d'x' -f1)

SCREEN_H=$(echo $SCREEN_RES | cut -d'x' -f2)

3 of 9

26/08/2026, 02:03

--- Page 4 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...


GHOST_X=100
GHOST_Y=100
MODE="FOLLOW"
FRAME_COUNT=0

echo "Coletando quadros para o GIF (Pressione CTRL+C para compilar)..."

trap compile_gif INT

compile_gif() {
    echo -e "\n=== Compilando GIF da animação...
    ==="
    convert -delay 10 -loop 0 "$FRAME_DIR"/
    frame_*.png /tmp/fantasma_perseguicao.gif
    echo "GIF gerado com sucesso em: /tmp/
    fantasma_perseguicao.gif"
    exit 0
}

while true; do
    if [ -f "$POS_FILE" ]; then
        source "$POS_FILE"

        # Se houve clique, alterna para modo
        aleatório
        if [ "$CLICK" -eq 1 ]; then
            MODE="RANDOM"
        fi

        if [ "$MODE" == "FOLLOW" ]; then
            # Fantasma se move gradualmente em


4 of 9

26/08/2026, 02:03

--- Page 5 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...


direção ao ponteiro real
    GHOST_X=$(( GHOST_X + (X - GHOST_X) / 2
))
    GHOST_Y=$(( GHOST_Y + (Y - GHOST_Y) / 2
))
    else
        # Modo livre: movimento aleatório pela
tela
        GHOST_X=$(( (RANDOM % SCREEN_W) ))
        GHOST_Y=$(( (RANDOM % SCREEN_H) ))

        # Chance de voltar a seguir
        if [ $((RANDOM % 20)) -eq 0 ]; then
            MODE="FOLLOW"
        fi
    fi

    # Registra posição no log
    echo "Frame $FRAME_COUNT | Modo: $MODE |
    Fantasma em X:$GHOST_X Y:$GHOST_Y" >>
    "$TRAJECTORY_LOG"

    # Gera o quadro do GIF usando ImageMagick
    (Fundo escuro com ponto de fantasma)
    FRAME_NAME=$(printf "%s/frame_%04d.png"
    "$FRAME_DIR" "$FRAME_COUNT")
    convert -size 400x300 canvas:black \
        -fill cyan -draw "circle $((GHOST_X *
        400 / SCREEN_W)),$((GHOST_Y * 300 / SCREEN_H))
        $((GHOST_X * 400 / SCREEN_W + 5)),$((GHOST_Y * 300
        / SCREEN_H))" \
        -fill red -draw "circle $((X * 400 /


5 of 9

26/08/2026, 02:03

--- Page 6 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...

SCREEN_W)),$((Y * 300 / SCREEN_H)) $((X * 400 /
SCREEN_W + 3)),$((Y * 300 / SCREEN_H))" \
"$FRAME_NAME"

FRAME_COUNT=$((FRAME_COUNT + 1))

# Limite de segurança de quadros para o GIF
if [ $FRAME_COUNT -ge 100 ]; then
    compile_gif
fi
fi
sleep 0.1
done

Prompt para rodar: ./2_ghost_animator.sh

Prompt para visualizar: tail -f /tmp/
ghost_trajectory.log

# Arquivo 3: 3_radar_oscilloscope.sh (Osciloscópio/Radar de Espectro)

Função: Desenha na tela ou gera um log em formato de grade (radar quadriculado) indicando a localização relativa do fantasma sobre a tela.

Bash

#!/bin/bash
# 3_radar_oscilloscope.sh - Simulação de Radar Quadriculado / Osciloscópio

POS_FILE="/tmp/mouse_pos.txt"
RADAR_LOG="/tmp/radar_spectrum.log"

6 of 9

26/08/2026, 02:03

--- Page 7 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...

GRID_SIZE=10

while true; do

    if [ -f "$POS_FILE" ]; then
        source "$POS_FILE"

        # Resolução fixa para o radar ASCII
(GRID_SIZE x GRID_SIZE)

            SCREEN_RES=$(xrandr | grep '*' | awk
'{print $1}' | head -n 1)

            SCREEN_W=$(echo $SCREEN_RES | cut -d'x' -
f1)

            SCREEN_H=$(echo $SCREEN_RES | cut -d'x' -
f2)

            TARGET_GX=$( X * GRID_SIZE / SCREEN_W ))
            TARGET_GY=$( Y * GRID_SIZE / SCREEN_H ))

            # Desenha a grade
            OUTPUT="\n=== RADAR DE ESPECTRO
(OSCILOSÓPIO) ===\n"

            OUTPUT+=" +---+\n"

            for row in $(seq 0 $((GRID_SIZE - 1))); do
                LINE=" | "
                for col in $(seq 0 $((GRID_SIZE - 1)));

do

                if [ "$row" -eq "$TARGET_GY" ] && [
"$col" -eq "$TARGET_GX" ]; then
                    LINE+="X " # Posição do

fantasma/mouse

            else

7 of 9

26/08/2026, 02:03

--- Page 8 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...

LINE+=". " # Quadriculado do
radar
fi
done
LINE+="|\n"
OUTPUT+="$LINE"
done
OUTPUT+=" +---+"
echo -e "$OUTPUT" > "$RADAR_LOG"
fi
sleep 0.2
done

Prompt para rodar: ./3_radar_oscilloscope.sh

Prompt para visualizar: watch -n 0.2 cat /tmp/
radar_spectrum.log

# Guia de Execução Multiterminal

Para rodar todo o sistema e monitorar via tail e cat:

1. Terminal 1 (Rastreamento):

Bash

chmod +x *.sh
./1_mouse_tracker.sh

2. Terminal 2 (Visualizar Log do Mouse):

Bash

tail -f /tmp/mouse_tracker.log

3. Terminal 3 (Gerador de Fantasma e GIF):

Bash

8 of 9

26/08/2026, 02:03

--- Page 9 ---

Scripts Bash para Rastreamento e Radar de Mouse - Googl...

about:reader?url=https%3A%2F%2Fgemini.google.com%...

./2_ghost_animator.sh

#### 4. Terminal 4 (Visualizar Trajetória do Fantasma):

Bash

tail -f /tmp/ghost_trajectory.log

#### 5. Terminal 5 (Osciloscópio / Radar):

Bash

./3_radar_oscilloscope.sh

#### 6. Terminal 6 (Visualizar Osciloscópio Quadriculado em Tempo Real):

Bash

watch -n 0.2 cat /tmp/radar_spectrum.log

Ao encerrar o script 2 (2_ghost_animator.sh) com CTRL+C, o arquivo de animação em GIF /tmp/fantasma_perseguicao.gif será compilado e salvo automaticamente.

Como deseja prosseguir com a implementação do script?

9 of 9

26/08/2026, 02:03