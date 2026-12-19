#!/bin/bash

# Pastas de destino
PASTA_AUDIO="$HOME/Gravacoes_Audio"
PASTA_TEXTO="$PASTA_AUDIO/textos"

# Cria as pastas caso não existam
mkdir -p "$PASTA_AUDIO"
mkdir -p "$PASTA_TEXTO"

# Configurações do hardware
DISPOSITIVO="alsa_output.pci-0000_00_1b.0.analog-stereo.monitor"
DURACAO=45  # Reduzido para 45s para dar margem de 15s para o Sphinx transcrever dentro do mesmo minuto

# --- LOGICA DO LIMITADOR DE ARQUIVOS (Máximo 10) ---
# Limpa áudios antigos se passar de 10
TOTAL_AUDIOS=$(ls -1 "$PASTA_AUDIO"/*.wav 2>/dev/null | wc -l)
if [ "$TOTAL_AUDIOS" -ge 10 ]; then
    AUDIO_ANTIGO=$(ls -tr "$PASTA_AUDIO"/*.wav | head -n 1)
    rm -f "$AUDIO_ANTIGO"
fi

# Limpa textos antigos se passar de 10
TOTAL_TEXTOS=$(ls -1 "$PASTA_TEXTO"/*.txt 2>/dev/null | wc -l)
if [ "$TOTAL_TEXTOS" -ge 1000 ]; then
    TEXTO_ANTIGO=$(ls -tr "$PASTA_TEXTO"/*.txt | head -n 1)
    rm -f "$TEXTO_ANTIGO"
fi
# ----------------------------------------------------

# Gera o nome base único com data e hora
DATA_ATUAL=$(date +"%Y-%m-%d_%H-%M-%S")
ARQUIVO_WAV="$PASTA_AUDIO/audio_$DATA_ATUAL.wav"
ARQUIVO_TXT="$PASTA_TEXTO/texto_$DATA_ATUAL.txt"


# PARTE 1: Grava o áudio do desktop em 16kHz Mono nativo
timeout "$DURACAO" parec -d "$DISPOSITIVO" \
                         --file-format=wav \
                         --rate=16000 \
                         --channels=1 \
                         "$ARQUIVO_WAV"

# PARTE 2: Transcrição automática com o PocketSphinx
# O Sphinx lê o WAV recém-criado e joga o texto na pasta de textos
if [ -f "$ARQUIVO_WAV" ]; then
    pocketsphinx_continuous -infile "$ARQUIVO_WAV" > "$ARQUIVO_TXT" 2>/dev/null
fi

