# Referencias uteis

Materiais preservados porque tem conteudo aproveitavel para o pet virtual ou para outros projetos do deposito.

## `gravar_audio.sh`

Script Bash original do usuario. Grava a **saida de audio do desktop** (fonte `.monitor` do ALSA/PulseAudio)
em WAV 16 kHz mono, faz rotacao de arquivos (max. 10 WAV e 1000 TXT) e transcreve com **PocketSphinx**,
salvando o texto em `~/Gravacoes_Audio/textos/`.

Pontos aproveitaveis para o `pet_virtual.py`:

- gravacao via `parec -d <dispositivo>.monitor --rate=16000 --channels=1` (ja usado pelo pet);
- backend de transcricao **PocketSphinx** (`pocketsphinx_continuous -infile`), alternativa ao Whisper;
- rotacao de arquivos de audio/texto e salvamento em disco em vez de so em memoria.

O dispositivo esta hardcoded no script original; no pet, o dispositivo e detectado via `pactl`.

## `mouse-tracker-radar.md`

Transcricao do PDF "Scripts Bash para Rastreamento e Radar de Mouse". Scripts Bash de:

- rastreamento do ponteiro com `xdotool getmouselocation` e deteccao de clique com `xinput query-state`;
- "fantasma" que **segue o cursor** e entra em **modo aleatorio quando ha clique** (comportamento neko/sheep);
- geracao de GIF da trajetoria com ImageMagick;
- radar ASCII da posicao relativa na tela.

Referencia de comportamento para o modo `--modo seguir` do pet. Atencao: as versoes originais usam
`eval` e `source` em arquivos de `/tmp`, inseguros em multi-usuario; a versao refatorada (ver
`archive/abandonedware/pendrive-disk-operational-system.md`) substitui por parsing com regex, `flock` e systemd.
