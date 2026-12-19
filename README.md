# lemistral_deposito
Deposito só do Le Mistral não utilizar sem manter organizado

## Pet virtual (`pet_virtual.py`)

Pet de área de trabalho para Linux GNU, em Python + Tkinter, estilo neko/sheep:
uma janela pequena e transparente que fica sempre por cima.

- **Passeia pela tela** sozinho (`--modo passear`) ou **segue o cursor** (`--modo seguir`).
- **Lê a tela** periodicamente via OCR e reage com frases quando reconhece assunto (terminal, navegador, música...).
- **Ouve a saída de áudio do sistema** (fonte `.monitor` do PulseAudio/PipeWire), mede o nível de volume e, se houver Whisper, transcreve os trechos.
- **Fala frases de vez em quando** em um balão de fala (e em voz alta se `espeak` estiver instalado).
- **Ao clicar no pet**, abre um campo de recado e grava tudo em `~/recados_pet.txt` (ou no caminho de `--notas`), com data e hora.

Tudo é processado **localmente**: nada de tela ou áudio é enviado para a rede.

### Dependências

Obrigatória:

- Python 3 + Tkinter (`sudo apt install python3-tk` no Debian/Ubuntu)

Opcionais (o pet continua funcionando sem elas, apenas com menos recursos):

- Leitura de tela: `tesseract` (OCR) + uma captura de tela (`gnome-screenshot`, `scrot`, ImageMagick `import` ou Pillow)
- Áudio do sistema: `pactl` + `parec` (pacote `pulseaudio-utils`; no PipeWire, `pipewire-pulse`)
- Transcrição de áudio: `whisper` (CLI ou módulo Python)
- Voz das frases: `espeak`

### Uso

```bash
python3 pet_virtual.py                 # passeia pela tela
python3 pet_virtual.py --modo seguir   # segue o cursor
python3 pet_virtual.py --notas ~/meus_recados.txt
python3 pet_virtual.py --sem-tela --sem-audio --sem-frases
```

Os recados ficam em `~/recados_pet.txt`, um por linha:

```
2025-01-02 03:04:05 | lembrar do café
```

O pet também anota no `~/pet_diario.txt` (configurável com `--diario`) tudo que coleta: o texto lido da tela e o nível/transcrição do áudio, com data e hora.

### Testes

A lógica (recados, fontes de áudio, frases) não precisa de display:

```bash
python3 -m unittest -v
```
