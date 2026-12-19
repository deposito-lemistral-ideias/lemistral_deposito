# Cursor fantasma autônomo (`ghost_autonomous.sh`)

Baseado no conceito de **segundo cursor** (Multi-Pointer X), mas **sem uma pessoa** controlando:
um cursor fantasma **vaga sozinho** pela área de trabalho, às vezes **pausa ("hover") antecipando
um clique** e depois **simula o clique** com um anel vermelho. No final — ou com `CTRL+C` — o script
gera um **GIF animado** do trajeto, para testar uma animação que **se move sozinha**.

## Como funciona

- O cursor (seta ciano) anda em direção a alvos aleatórios, com movimento suave quadro a quadro.
- Com chance configurável, entra em **hover** (seta amarela, parado) por 4 frames — a "antecipação" do clique.
- Em seguida simula o **clique** (anel vermelho) por 6 frames e registra no log.
- Cada frame é salvo em PNG; ao terminar (`FRAME_LIMIT`) ou com `CTRL+C`, os frames viram um GIF em loop.

Diferente do script de rastreamento de mouse das `referencias/`, este **não lê nenhum dispositivo**,
**não usa `eval`/`source`** e **não mexe no cursor real**: é 100% simulado e seguro para testar.

## Dependência

```bash
sudo apt install imagemagick
```

## Uso rápido

```bash
./ghost_autonomous.sh                 # vaga e gera /tmp/fantasma_autonomo.gif (150 frames)
FRAME_LIMIT=300 ./ghost_autonomous.sh # animação mais longa
CLICK_PERIOD=10 ./ghost_autonomous.sh # cliques mais frequentes
```

Para assistir ao GIF:

```bash
xdg-open /tmp/fantasma_autonomo.gif
```

## Teste automatizado

```bash
./test_ghost_autonomous.sh
```

O teste gera um GIF de 8 frames em tempo real, valida o número de frames e confirma que os cliques
simulados ficaram no log. Saudável rodar em qualquer máquina Linux com ImageMagick — não precisa de
sessão gráfica nem de mouse.

## Configuração (variáveis de ambiente)

| Variável | Padrão | Função |
| --- | --- | --- |
| `FRAME_LIMIT` | `150` | frames antes de compilar o GIF |
| `DELAY` | `0.08` | segundos entre frames |
| `CLICK_PERIOD` | `45` | chance de antecipar clique por frame (menor = mais cliques) |
| `SCREEN_W` / `SCREEN_H` | detecta via `xrandr` | resolução virtual da tela (padrão 1920x1080) |
| `FRAME_DIR` | `/tmp/ghost_autonomo_frames` | frames PNG gerados |
| `OUTPUT_GIF` | `/tmp/fantasma_autonomo.gif` | GIF final |
| `TRAJECTORY_LOG` | `/tmp/ghost_autonomo.log` | log do trajeto e dos cliques |

Exemplo com resolução fixa e saída personalizada:

```bash
SCREEN_W=1280 SCREEN_H=720 OUTPUT_GIF="$HOME/meu_gif.gif" ./ghost_autonomous.sh
```
