--- Page 1 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

1 of 21

23/08/2026, 11:35

--- Page 2 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

# LLMs intranet kiwix

Integrating Large Language Models (LLMs) with Kiwix over a local intranet creates a fully offline, self-hosted search and knowledge-retrieval ecosystem. This setup eliminates the need for external internet access or vector databases while keeping computational overhead low. LM Studio

# Architecture Overview

[Extracted image: /tmp/agent-files/tool-results-ocr-881e08ff760454a14938b96a83525aaec625a2b1ecfc1eaad3d2b3114277acb5-2a89768f/images/page-0002-image-0001.jpg]

# Key Components

- **Kiwix Server (kiwix-serve):** Hosts compressed web archives (.zim files containing Wikipedia, DevDocs, Stack Exchange, or custom intranet wikis) locally and exposes an OPDS/HTTP API. LM Studio
- **Local LLM Engine:** Runs models locally (e.g., via Ollama, vLLM, or LM Studio) without cloud dependencies. LM Studio
- **Kiwix-LLM Integration Middleware:** Connects the LLM to Kiwix via function calling Model Context Protocol (MCP) or custom C:\tools\i.e.g., llm-tools

2 of 21

23/08/2026, 11:35

--- Page 3 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

calling, Model Context Protocol (MCP), or custom CLI tools (e.g., llm-tools-kiwix, LocalWiki). LM Studio

# Integration Approaches

|  Method | How It Works | Best For  |
| --- | --- | --- |
|  **Tool Calling / Plugin** (e.g., llm-tools-kiwix) | The LLM dynamically searches local .zim archives and fetches relevant article text when needed. | Low memory overhead; no pre-indexing required.  |
|  **Kiwix OPDS API Integration** | Uses Kiwix's built-in XML/OPDS feed endpoints to search and scrape articles directly on local port 8080. | Single-board computers (SBCs), edge devices, air-gapped networks.  |
|  **Traditional Local RAG** | Ingests parsed .zim HTML text into a local vector database (e.g., ChromaDB, Qdrant). | Semantic vector search rather than exact keyword match.  |

# Implementation Steps

1. Host Kiwix on the Intranet:

Download .zim files and serve them over your local network:

Bash

kiwix-serve --port=8080 /path/to/archive.zim

2. Connect the LLM Middleware:

Use a dedicated plugin (such as llm-tools-kiwix or LM Studio's localwiki extension): LM Studio

Bash

3 of 21

23/08/2026, 11:35

--- Page 4 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

llm install llm-tools-kiwix
export KIWIX_HOME="/path/to/zim/files"

### 3. Query via the Local LLM:

Run tool-aware prompts through your local interface (e.g., Open WebUI or CLI):

GitHub

Bash

llm -m llama3.2 --tool kiwix_search_and_collect "Explain Docker rootle

Want instructions for setting up custom ZIM files from your own internal wiki?

↪ Sim

Repita o ultimo resultado em portugues e converta para instalar e configurar em Debian

A integração de Modelos de Linguagem de Grande Porte (LLMs) com o Kiwix em uma intranet local cria um ecossistema de busca e recuperação de conhecimento totalmente offline e auto-hospedado. Essa estrutura elimina a necessidade de conexão com a internet ou bancos de dados vetoriais complexos, mantendo o consumo de recursos baixo.

Visão Geral da Arquitetura

[ Usuários da Rede Local / Intranet ]

[Extracted image: /tmp/agent-files/tool-results-ocr-881e08ff760454a14938b96a83525aaec625a2b1ecfc1eaad3d2b3114277acb5-2a89768f/images/page-0004-image-0001.jpg]

4 of 21

23/08/2026, 11:35

--- Page 5 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

Aplicação de LLM Local (ex: Open WebUI, AnythingLLM, Ollama)
Chamada de Ferramenta / API
Middleware Kiwix / MCP (ex: llm-tools-kiwix, LocalWiki)
API OPDS / Leitor ZIM
Servidor Kiwix (Debian) (kiwix-serve na porta 8080)
Armazenamento Local
[ Arquivos .ZIM: Wikipédia, Stack Exchange, DevDocs, etc. ]

# Métodos de Integração

|  Método | Como Funciona | Ideal Para  |
| --- | --- | --- |
|  **Chamada de Ferramentas / Plugin** | O LLM pesquisa dinamicamente nos arquivos .zim locais e recupera o texto dos artigos quando necessário. | Baixo uso de memória; sem necessidade de pré-indexação.  |
|  **Integração via API OPDS do Kiwix** | Utiliza os endpoints XML/ OPDS nativos do Kiwix para buscar e extrair artigos diretamente na porta 8080. | Redes isoladas (*air-gapped*), servidores Debian e dispositivos *edge*.  |
|  **RAG Local Tradicional** | Processa o texto HTML dos arquivos .zim e os insere em um banco de dados vetorial local (ex: ChromaDB, Qdrant). | Busca semântica por vetores em vez de busca por palavras-chave exatas.  |

# Instalação e Configuração no Debian

1 Instalar as Dependências e o Kiwix no Debian

5 of 21

23/08/2026, 11:35

--- Page 6 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

## 1. Instalar as Dependências e o Kiwix no Debian

Atualize o sistema e instale o kiwix-tools via apt:

Bash

sudo apt update && sudo apt install -y kiwix-tools python3-pip python3-venv

## 2. Baixar um Arquivo .zim

Crie um diretório para armazenar os arquivos da base de conhecimento (exemplo com a Wikipédia em português):

Bash

sudo mkdir -p /var/kiwix/zims

cd /var/kiwix/zims

sudo wget https://download.kiwix.org/zim/wikipedia/wikipedia_pt_all_nopic_2

## 3. Criar um Serviço no Systemd para Executar o kiwix-serve

Crie o arquivo de serviço para que o servidor rode automaticamente no boot do Debian:

Bash

sudo nano /etc/systemd/system/kiwix.service

Cole a seguinte configuração:

Ini, TOML

[Unit]

Description=Servidor Kiwix Intranet

After=network.target

[Service]

Type=simple

User=nobody

6 of 21

23/08/2026, 11:35

--- Page 7 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

ExecStart=/usr/bin/kiwix-serve --port=8080 /var/kiwix/zims/*.zim
Restart=on-failure

[Install]
WantedBy=multi-user.target

Ative e inicie o serviço:

Bash

sudo systemctl daemon-reload
sudo systemctl enable --now kiwix

#### 4. Configurar o LLM Local e a Ferramenta de Conexão

Crie um ambiente virtual Python para o LLM e a ferramenta de integração com o Kiwix:

Bash

python3 -m venv ~/llm-env
source ~/llm-env/bin/activate
pip install llm llm-tools-kiwix

#### 5. Executar Consultas Integradas

Defina o caminho dos arquivos .zim e execute o modelo local com suporte a busca no Kiwix:

Bash

export KIWIX_HOME="/var/kiwix/zims"
llm -m llama3.2 --tool kiwix_search_and_collect "Explique o modo rootless c

7 of 21

23/08/2026, 11:35

--- Page 8 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

Mostre um passo a passo pós configuração de alguém utilizando o novo banco de dados com toda wikipedia offline somente pela intranet com diálogos de NPCs leigos e NPCs veteranos que instalaram e utilizaram por anos ex

**Cenário Descritivo:** Uma sala de conferência virtual via intranet local em um servidor Debian totalmente isolado. Em tela dividida, a interface em HTML puro exibe um terminal e um grid gráfico retrô estilo RRPG. Quatro NPCs debatem como operacionalizar a Wikipédia offline do Kiwix para mestrar um MMORPG solo e em grupo.

**Participantes:**

- **NPC Técnico (+1):** Apresenta o contexto e a infraestrutura local.
- **NPC Veterano (+1):** Utiliza o Kiwix há anos e orienta as consultas.
- **NPC Leigo (+1):** Traz dúvidas sobre a integração do LLM e o uso no jogo.
- **NPC Leigo (+2):** Pergunta sobre as fichas, mapas e automações do sistema.

**NPC Técnico (+1):** Bem-vindos à reunião do projeto. O nosso Kiwix já está rodando localmente na porta 8080 do servidor Debian com a Wikipédia inteira offline. O objetivo hoje é mostrar como usar essa base para criar cenários, personagens e mecânicas de um MMORPG estilo livro-jogo, salvando tudo em arquivos de texto via Bash Shell e exibindo em uma interface HTML puro com chat, fichas, mapas e dados.

**NPC Leigo (+1):** Mas como a gente puxa os dados da Wikipédia offline sem internet para montar a história do jogo?

**NPC Veterano (+1):** É simples. Como o Kiwix expõe uma API local, o LLM consulta a base offline via ferramenta de busca local. Se você precisa criar uma missão ambientada em um bioma específico ou baseada em um mito antigo, o LLM pesquisa no Kiwix e estrutura a narrativa em três atos: início, meio e fim.

### Passo 1: Consulta e Geração da História (Início, Meio e Fim)

**NPC Leigo (+1):** Como fica o comando no terminal para gerar essa história?

**NPC Veterano (+1):** Você roda o script de integração que faz a chamada ao LLM local apontando para o Kiwix:

8 of 21

23/08/2026, 11:35

--- Page 9 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

Bash

#!/bin/bash
# script: gerar_historia.sh
export KIWIX_HOME="/var/kiwix/zims"

echo "=== GERANDO CENÁRIO E NARRATIVA VIA KIWIX + LLM ==="
llm -m llama3.2 --tool kiwix_search_and_collect \
"Consulte a Wikipédia offline sobre Mitologia Nórdica e Bioma de Tundra.
Elabore uma campanha de RPG com início, meio e fim, no formato livro-jogo
(Ex: 'Se escolher ir pela caverna, vá para a Seção 2; se ir pela montanha,
> /var/www/html/rpg/historia_atual.txt

echo "História gerada e salva em /var/www/html/rpg/historia_atual.txt"

# Passo 2: Estrutura do Banco de Dados em Texto Puro (Bash)

NPC Leigo (+2): Onde ficam salvas as fichas dos personagens, inventários e status sem usar um banco SQL complexo?

NPC Técnico (+1): Usamos arquivos .txt no próprio sistema de arquivos do Debian. Cada personagem tem um arquivo formatado com chave e valor:

Bash

#!/bin/bash
# script: criar_ficha.sh
PERSONAGEM=$1
FORCA=$2
AGILIDADE=$3
VIDA=$4

DIR_FICHAS="/var/www/html/rpg/db/fichas"
mkdir -p "$DIR_FICHAS"

cat <<EOF > "$DIR_FICHAS/${PERSONAGEM}.txt"
NOME=$PERSONAGEM
FORCA=$FORCA
AGILIDADE=$AGILIDADE
VIDA_ATUAL=$VIDA
VIDA_MAX=$VIDA
XP=0
NIVEL=1
INVENTARIO=Espada_Amadora,Pocao_Vida

9 of 21

23/08/2026, 11:35

--- Page 10 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

EOF

echo "Ficha de $PERSONAGEM salva com sucesso."

### Passo 3: Sistema de Rolagem de Dados e Dificuldade

**NPC Veterano (+1):** Para testes de perícia, combates e drops de itens, rodamos funções nativas em Bash que calculam as rolagens e verificam as chances:

Bash

#!/bin/bash
# script: rolar_dados.sh
LADOS=${1:-20}
MODIFICADOR=${2:-0}
DADO=$( ( RANDOM % LADOS ) + 1 ))
TOTAL=$( DADO + MODIFICADOR ))

echo "Rolagem: d$LADOS ($DADO) + Mod ($MODIFICADOR) = $TOTAL"

# Teste de Dificuldade (DC)
DC=$3
if [ -n "$DC" ]; then
  if [ $TOTAL -ge $DC ]; then
    echo "RESULTADO: SUCESSO!"
  else
    echo "RESULTADO: FALHA!"
  fi
fi

### Passo 4: Automação Solo / Single Player (Estilo Eggdrop/Aliases)

**NPC Leigo (+2):** E se eu quiser jogar sozinho sem mestre, como o bot decide as ações dos inimigos e o drop de itens?

**NPC Técnico (+1):** Criamos *aliases* e scripts no estilo bot Eggdrop para processar o turno do inimigo e calcular o *loot*:

Bash

#!/bin/bash
# script: bot_combate.sh (Alias / Bot Solo)

10 of 21

23/08/2026, 11:35

--- Page 11 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

MONSTRO_NOME="Goblina_das_Cavernas"
MONSTRO_ATAQUE=12
DROP_CHANCE=$(( ( RANDOM % 100 ) + 1 ))

echo "=== TURNO DO BOT ($MONSTRO_NOME) ==="
DADO_BOT=$(( ( RANDOM % 20 ) + 1 ))
DANO=$(( DADO_BOT + 2 ))

echo "$MONSTRO_NOME atacou e causou $DANO de dano!"

# Checagem de Drop
if [ $DROP_CHANCE -le 30 ]; then
    ITEM_DROP="Escudo_de_Madeira"
    echo "DROP: O monstro deixou cair [$ITEM_DROP]! (Chance: $DROP_CHANCE%)"
else
    echo "DROP: Nenhum item recebido."
fi

## Passo 5: Interface Gráfica e Chat em HTML Puro

**NPC Leigo (+1):** Como tudo isso se junta em uma página para jogar pelo navegador na intranet?

**NPC Técnico (+1):** Com um HTML simples que carrega o chat, o mapa no estilo RRPG, botões estilizados e a animação de dano via imagens/GIFs:

HTML

<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8"/>
<title>RRPG Intranet - Terminal MMORPG</title>
<style>
body { background-color: #121212; color: #00ff00; font-family: monospace
.painel { display: flex; gap: 20px; }
.chat-box { width: 60%; height: 350px; border: 2px solid #00ff00; padding:
.mapa-box { width: 35%; border: 2px solid #00ff00; padding: 10px; text-
.botao-gif { background: url('botao_bg.gif') no-repeat center; background:
.animacao-dano { display: none; color: red; font-size: 24px; font-weight:
@keyframes piscar { 0% { opacity: 1; } 50% { opacity: 0; } 100% { opacity:
</style>
</head>
<body>

11 of 21

23/08/2026, 11:35

--- Page 12 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

RRPG Intranet - Painel de Controle


<div class="painel">
    <div class="chat-box" id="chat">
        [SISTEMA]: Conectado ao Kiwix Debian Intranet.

        [NARRADOR]: Você está na entrada da Tundra. Vá pa
    </div>



<div class="mapa-box">
    <h3>Mapa da Região</h3>
    <img src="mapa_grid.png" alt="Mapa RRPG" width="200">


    <div id="dano-fx" class="animacao-dano"> -15 HP (Dano Crítico!) ,
    </div>
</div>



<!-- Botões Estilizados -->
<button class="botao-gif" onclick="rolarDado()">Rolar d20</button>
<button class="botao-gif" onclick="executarAcao('Pagina 02')">Ir para Pág
<button class="botao-gif" onclick="executarAcao('Pagina 03')">Ir para Pág
<button class="botao-gif" onclick="atacarBot()">Atacar Monstro</button>



<script>
    function rolarDado() {
        let resultado = Math.floor(Math.random() * 20) + 1;
        document.getElementById('chat').innerHTML += '[DADO]:
    }

    function atacarBot() {
        let fx = document.getElementById('dano-fx');
        fx.style.display = 'block';
        setTimeout(() => { fx.style.display = 'none'; }, 1500);
        document.getElementById('chat').innerHTML += '[COMBATE]:
    }

    }



    function executarAcao(opcao) {
        document.getElementById('chat').innerHTML += '[LIVRO-JOGO]
    }
</script>


</script>



</body>
</html>

**NPC Veterano (+1):** Com essa estrutura, qualquer máquina da rede local acessa o endereço do servidor Debian, consulta a Wikipédia offline pelo Kiwix para gerar o universo do jogo e executa as rolagens e salvar de fichas direto nos arquivos do

12 of 21

23/08/2026, 11:35

--- Page 13 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

sistema, sem depender de conexão externa.

Para manter o jogo mais realista e não depender muito do player para quando tem outros jogando em rede local esperando por uma jogada pode ser incluído um contrab que mantém a entropia do cenário e descreve o q

**Cenário Descritivo:** A tela do terminal exibe o editor `crontab` - e em execução no Debian. Os quatro NPCs analisam os arquivos de log no servidor enquanto simulam a passagem de tempo do mundo do jogo para jogadores conectados na intranet em turnos diferentes.

**Participantes:**

- **NPC Técnico (+2):** Apresenta as automações de *cron*, atualização de mundo e prevenção de desbalanceamento.
- **NPC Veterano (+2):** Explica a física do tempo no RRPG, fadiga, estagnação e eventos de entropia.
- **NPC Leigo (+3):** Pergunta sobre a lentidão no progresso e o acúmulo de atributos.
- **NPC Leigo (+4):** Questiona como o jogo avança quando o jogador está offline.

**NPC Técnico (+2):** Para evitar que o jogo fique estático enquanto um jogador está offline ou demorando para jogar, usamos o Cron do Debian. Ele executa rotinas periódicas (a cada X minutos ou horas) que simulam a entropia do mundo, controlam os NPCs e equilibram o avanço dos personagens.

**NPC Leigo (+3):** Mas e se um jogador passar o dia inteiro jogando e subir 20 níveis, enquanto o amigo só pode jogar 30 minutos à noite? Como o jogo impede esse desbalanço?

**NPC Veterano (+2):** Implementamos três mecânicas clássicas de RPGs assíncronos: **Fadiga por Turno (Rendimento Decrescente)**, **Nivelamento Dinâmico de Ameaças (Level Scaling)** e **Descanso Acumulado (Resting Bonus)**. Quem joga demais ganha cada vez menos XP por hora: quem joga pouco acumula bônus de aprendizado

13 of 21

23/08/2026, 11:35

--- Page 14 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

cada vez menos x1 por hora, quem joga pouco acúmula bônus de aprendizado enquanto esteve offline.

## Passo 1: O Cron da Entropia do Mundo (Mundo Ativo Offline)

**NPC Leigo (+4):** O que exatamente o Cron faz quando ninguém está digitando nada?

**NPC Técnico (+2):** Ele altera as variáveis do cenário nos arquivos de texto: muda o clima, move patrulhas inimigas, deteriora itens e faz os personagens parados realizarem ações passivas de ambientação.

Edite o crontab do servidor Debian:

Bash

crontab -e

Adicione as rotinas temporais:

Snippet de código

# A cada 15 minutos: Atualiza a entropia do cenário e ações dos personagens
*/15 * * * * /var/www/html/rpg/scripts/cron_entropia.sh

# A cada 1 hora: Processa regeneração, fadiga de treino e bônus de descanso
0 * * * * /var/www/html/rpg/scripts/cron_sincronia.sh

## Passo 2: Script de Entropia e Ações dos Personagens Parados

**NPC Veterano (+2):** Este script lê quem está inativo e insere eventos no histórico do chat automaticamente:

Bash

#!/bin/bash

# script: /var/www/html/rpg/scripts/cron_entropia.sh

DIR_FICHAS="/var/www/html/rpg/db/fichas"
CHAT_LOG="/var/www/html/rpg/db/chat.txt"

14 of 21

23/08/2026, 11:35

--- Page 15 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

# Array de eventos aleatórios de ambiente/entropia

EVENTOS=(

"Uma tempestade de neve fraca começa a soprar na região."

"O fogo da fogueira do acampamento diminui, deixando as sombras mais dens"

"Sons de uivos à distância indicam que alcateias estão se movimentando."

"Um mercador ambulante passa pela estrada, mas não vê ninguém acordado."

)

# Seleciona evento aleatório

EVENTO_SORTEADO=${EVENTOS[$(( RANDOM % ${#EVENTOS[@]} ))]}

echo "**"[MUNDO/ENTROPIA]:**" >> "$CHAT

# Checa personagens inativos

for FICHA in "$DIR_FICHAS"/*.txt; do

if [ -f "$FICHA" ]; then

NOME=$(grep "NOME=" "$FICHA" | cut -d'=' -f2)

STATUS=$(grep "STATUS=" "$FICHA" | cut -d'=' -f2)

if [ "$STATUS" == "OCIOSO" ]; then

ACOES_OCIOSAS=(

"$NOME afia sua lâmina sentado próximo à parede de pedra."

"$NOME ajusta as tiras de sua armadura enquanto aguarda as ordens."

"$NOME consulta seu mapa de couro tentando reconhecer a rota."

)

ACAO_SORTEADA=${ACOES_OCIOSAS[$(( RANDOM % ${#ACOES_OCIOSAS[@]} ))]}

echo "**"[AUTOMAÇÃO]:**" >> "$CHAT_

fi

fi

done

## Passo 3: Mecânica de Balanceamento e Sincronização em Horários Diferentes

**NPC Leigo (+3):** Como funciona o cálculo para o jogador que joga menos não ficar para trás?

**NPC Técnico (+2):** Usamos o script de sincronia rodando no Cron de 1 em 1 hora. Ele concede **Bônus de Descanso (XP Rested)** para quem está offline e aplica **Fadiga** para quem realizou mais de 50 ações no mesmo dia.

Bash

#!/bin/bash

# script: /var/www/html/rpg/scripts/cron_sincronia.sh

15 of 21

23/08/2026, 11:35

--- Page 16 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

DIR_FICHAS="/var/www/html/rpg/db/fichas"

for FICHA in "$DIR_FICHAS"/*.txt; do
  [ -f "$FICHA" ] || continue

STATUS=$(grep "STATUS=" "$FICHA" | cut -d'=' -f2)
XP_BONUS_ATUAL=$(grep "XP_RESTED=" "$FICHA" | cut -d'=' -f2 || echo "0")
ACOES_HOJE=$(grep "ACOES_HOJE=" "$FICHA" | cut -d'=' -f2 || echo "0")

if [ "$STATUS" == "OCIOSO" ]; then
  # Jogador Offline / Parado: Ganha acúmulo de XP Rested (Até o limite de
  NOVO_BONUS=$( XP_BONUS_ATUAL + 50 ))
  if [ $NOVO_BONUS -gt 500 ]; then NOVO_BONUS=500; fi

  # Atualiza o arquivo de texto da ficha
  sed -i "s/XP_RESTED=.*/XP_RESTED=$NOVO_BONUS/" "$FICHA"

else
  # Jogador Ativo: Se jogou demais no dia, reduz multiplicador por fadiga
  if [ $ACOES_HOJE -gt 50 ]; then
    sed -i "s/MULTIPLICADOR_XP=.*/MULTIPLICADOR_XP=0.5/" "$FICHA"
  else
    sed -i "s/MULTIPLICADOR_XP=.*/MULTIPLICADOR_XP=1.0/" "$FICHA"
  fi
fi
done

# Passo 4: Tabela Experimental de Balanceamento Assíncrono

|  Condição do Jogador | Efeito de Balanceamento | Mecanismo no Script (Texto/Bash)  |
| --- | --- | --- |
|  Offline por > 12 horas | Acumula *Rested XP* (Bônus de Experiência) | O Cron incrementa a chave XP_RESTED na ficha .txt. Na próxima batalha, todo XP ganho é dobrado até esgotar essa reserva.  |
|  Jogando por > 3 horas seguidas | Entra em estado de *Fadiga* | A chave MULTIPLICADOR_XP cai para 0.5, reduzindo os ganhos para evitar que ele monopolize o nível da sessão.  |

16 of 21

23/08/2026, 11:35

--- Page 17 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

sessão.

**Diferença de Nível entre Players**

*Level Scaling* do Grupo

O script de combate calcula a dificuldade da fase pela **média do grupo**, e dá bônus de XP adicional para o jogador de menor nível presente.

**NPC Leigo (+4):** Então, se eu entrar à noite, meu personagem vai ter descansado, acumulado bônus de XP, e as mensagens no chat vão mostrar o que aconteceu no acampamento enquanto eu esteve fora?

**NPC Veterano (+2):** Exatamente. O mundo continua respirando pela intranet via Cron. Quando você joga, seu ganho de XP é acelerado devido ao descanso, permitindo que você alcance rapidamente o nível dos jogadores que jogaram durante o dia, mantendo a campanha equilibrada sem frustrações.

e a BBS de quests da pra fazer um utilizando algum tipo de pagina aleatoria que puxa um tema para quest de tempos em tempos/

**Cenário Descritivo:** Uma tela de mural eletrônico estilo BBS (Mural de Anúncios de Taverna) é exibida no navegador pela intranet. No topo, há um GIF piscante com o texto "MURAL DE MISSÕES DE GUILDA". Quatro NPCs discutem como automatizar a geração contínua de *quests* usando o Kiwix offline e rotinas agendadas no Debian.

[Extracted image: /tmp/agent-files/tool-results-ocr-881e08ff760454a14938b96a83525aaec625a2b1ecfc1eaad3d2b3114277acb5-2a89768f/images/page-0017-image-0001.jpg]

17 of 21

23/08/2026, 11:35

--- Page 18 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

[Extracted image: /tmp/agent-files/tool-results-ocr-881e08ff760454a14938b96a83525aaec625a2b1ecfc1eaad3d2b3114277acb5-2a89768f/images/page-0018-image-0001.jpg]

Terminal retrô exibindo o mural de missões. Fonte:

IkonStudio / Getty Images

Participantes:

- NPC Técnico (+3): Explica como o Cron consulta a Wikipédia no Kiwix e publica novas missões em HTML de tempos em tempos.
- NPC Veterano (+3): Mostra como combinar tópicos aleatórios (geografia, história, biologia) para criar quests dinâmicas.
- NPC Leigo (+5): Pergunta de onde o script tira as ideias para as missões sem ter internet.
- NPC Leigo (+6): Questiona como os jogadores aceitam as missões e registram o progresso no banco de dados em arquivo .txt.

NPC Técnico (+3): Sim! É totalmente possível criar uma BBS de Quests automática. De tempos em tempos (ex: a cada 2 horas), um script Bash executa uma busca por um artigo aleatório na Wikipédia offline do Kiwix, envia o tema para o LLM gerar a quest com recompensa/dificuldade e atualiza a página web da BBS.

NPC Leigo (+5): E como o Kiwix escolhe um tema aleatório se ele está totalmente offline?

NPC Veterano (+3): O próprio Kiwix possui um endpoint ou lista de títulos no arquivo .zim. Nós sorteamos uma palavra-chave (ex: "Alquimia", "Vulcão", "Império Romano", "Caves") e o LLM transforma essa informação factual em uma missão de RPG com recompensa em ouro, XP e item de drop.

Passo 1: Script de Geração Automática de Quests (gerar_bbs_quest.sh)

NPC Técnico (+3): Este script sorteia um tema da Wikipédia local e salva a missão formatada em HTML no mural da intranet:

18 of 21

23/08/2026, 11:35

--- Page 19 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

Bash

#!/bin/bash

# script: /var/www/html/rpg/scripts/gerar_bbs_quest.sh

DIR_BBS="/var/www/html/rpg/db/bbs"

mkdir -p "$DIR_BBS"

# Lista de temas para sorteio inicial de busca no Kiwix

TEMAS=("Castelo" "Floresta" "Mitologia" "Mineral" "Caverna" "Peste" "Cavala"

TEMA_SORTEADO=${TEMAS[$(( RANDOM % ${#TEMAS[@]} ))]}

QUEST_ID=$(date +%s)

echo "=== BBS: Gerando Quest baseada em [$TEMA_SORTEADO] via Kiwix ==="

# O LLM pesquisa o tema no Kiwix e estrutura a missão

llm -m llama3.2 --tool kiwix_search_and_collect \

"Consulte no Kiwix o tema '$TEMA_SORTEADO' e crie uma Quest de RPG no forma

TITULO: [Nome da Quest]

DIFICULDADE: [Nível 1 a 5]

RECOMPENSA: [XP e Ouro]

DESCRICAO: [História curta baseada no fato histórico ou geográfico lido]

OBJETIVO: [Derrotar X ou Coletar Y]" \

> "$DIR_BBS/quest_${QUEST_ID}.txt"

# Converte os arquivos de texto em uma lista HTML pública

echo "<div class='quest-card'><h3>Quest #${QUEST_ID}</h3><pre>" > "$DIR_BBS

cat "$DIR_BBS"/quest_*.txt >> "$DIR_BBS/mural.html"

echo "</pre><button class='botao-gif' onclick=\"aceitarQuest('${QUEST_ID}')

## Passo 2: Agendamento no Cron do Debian

**NPC Leigo (+6):** Como fazer para o mural publicar uma missão nova automaticamente sem ninguém precisar rodar o script na mão?

**NPC Técnico (+3):** Adicionamos a chamada no Cron do servidor:

Snippet de código

# Gera uma nova quest na BBS a cada 2 horas

0 */2 * * * /var/www/html/rpg/scripts/gerar_bbs_quest.sh

Passo 2: Interface HTML/CSS de BBS estilo Taverna BBS

19 of 21

23/08/2026, 11:35

--- Page 20 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

# Passo 3: Interface HTML/CSS da BBS estilo Taverna KRPG

**NPC Veterano (+3):** Na interface web, o mural carrega as missões via HTML puro e permite que o jogador clique para aceitar a missão, vinculando o ID da *quest* diretamente à ficha do personagem (.txt):

HTML

<!DOCTYPE html>
<html lang="pt-br">
<head>
<meta charset="UTF-8"/>
<title>BBS - Mural de Missões de Guilda</title>
<style>
body { background-color: #0d0d0d; color: #ffaa00; font-family: monospace
.mural-container { border: 3px double #ffaa00; padding: 15px; background:
.quest-card { border: 1px solid #555; margin-bottom: 15px; padding: 10px;
.botao-gif { background: #333; color: #00ff00; border: 1px solid #00ff0;
</style>
</head>
<body>
<h1> BBS DE QUESTS - GUILDA DA INTRANET </h1>
Status do Servidor: Conectado à Wikipédia Offline via Kiwix


<div class="mural-container">
<h2>Mural de Contratos Disponíveis</h2>
<!-- Conteúdo carregado do arquivo mural.html gerado pelo Cron -->
<iframe src="db/bbs/mural.html" width="100%" height="400px" style="border">
</div>
<script>
function aceitarQuest(questId) {
alert("Quest #" + questId + " registrada na sua ficha de personagem!"
// Executa chamada interna para o script bash adicionar a quest no ar
}
</script>
</body>
</html>

# Fluxo da BBS Automatizada

Etapa

Ação no Servidor (Debian /
Kiwix)

Resultado no Jogo

20 of 21

23/08/2026, 11:35

--- Page 21 ---

Offline LLM Intranet Kiwix Integration - Google Gemini

https://gemini.google.com/app/be805a5e39afd8ea

|  **1. Agendamento** | O Cron dispara gerar_bbs_quest.sh a cada N horas. | O sistema "respawn" novas missões sem intervenção do mestre.  |
| --- | --- | --- |
|  **2. Consulta Kiwix** | O LLM lê fatos reais na Wikipédia offline (ex: *Batalha de Termópilas* ou *Geologia de Cavernas*). | As missões ganham contexto rico, único e variado.  |
|  **3. Atualização HTML** | O resultado é anexado ao arquivo mural.html em texto simples. | A BBS da intranet atualiza o quadro de avisos em tempo real para todos os jogadores.  |
|  **4. Aceite do Player** | O jogador clica em "Aceitar Quest" e o ID da missão grava na ficha .txt. | O progresso, recompensas e tempo de conclusão passam a ser geridos pelo Cron.  |

**NPC Leigo (+5):** Quer dizer que o mural vai parecer um quadro de avisos vivo em um MMORPG, onde novas missões aparecem sozinhas ao longo do dia com temas históricos e científicos extraídos da Wikipédia offline?

**NPC Técnico (+3):** Exatamente. Você tem uma fábrica infinita e offline de missões e cenários rodando direto no servidor Debian na sua intranet.

21 of 21

23/08/2026, 11:35