# Algoritmo principal — Engine de Wireds 3D

## Propósito

Esta é a fonte de verdade do projeto. A engine deve ensinar algorithmes, lógica de programação e digitação de forma incremental, com leitura quase intuitiva. O algoritmo é independente de linguagem e pode ser traduzido depois para HTML, JavaScript, Python, Bash, PHP, Portugol ou outra linguagem.

O projeto tem dois modos no mesmo HTML offline: um laboratório de wireds com NPCs em idle montando itens e mobs, e um campo automático de disco com gols, fichas, árbitro e muros. No laboratório, a entropia cresce com o movimento e com os efeitos, e seus marcos criam novos objetos 3D. Sprites ASCII art e pixel art podem substituir os primitivos 3D posteriormente, sem mudar o algoritmo.

## Limite inicial de legibilidade

Como referência de aprendizagem incremental, use o formato de lições curtas de freeCodeCamp e The Odin Project, sem copiar código. Neste repositório, o limite operacional é:

- Um único HTML offline, sem dependências externas.
- Um algoritmo-raiz e um README.
- No máximo 21 wireds de demonstração: 10 efeitos, 7 ativadores e 4 condições.
- Três objetos-base, três NPCs e três mobs de construção.
- Até oito objetos entrópicos simultâneos no laboratório, criados pelos marcos de entropia ou pelo efeito manual.
- No campo: dois gols opostos, dois defensores, um árbitro, um disco, 18 wireds próprios e dois muros de 12 blocos cada, começando com quatro blocos por muro.
- Uma cena 3D, quatro temas de teste no laboratório e o modo campo automático.
- Nenhum arquivo obsoleto na árvore ativa; versões anteriores ficam no histórico Git como abandonware.

## INÍCIO

```text
criar cena 3D vazia
criar objetos A, B e C com posição original, forma e cor
criar NPCs N1, N2 e N3 em idle
criar mobs M1, M2 e M3 para montagem do cenário
registrar inventário de cada NPC na ficha de personagem
inicializar entropia em 0 e definir os marcos de 20% em 20%
definir wireds de efeito, ativador e condição
mostrar a cena e aguardar o modo idle
```

## MEIO

```text
enquanto a cena estiver ativa:
    NPCs coletam mobs e os colocam nos pontos do cenário
    atualizar movimento livre dos NPCs
    gerar entropia pelo movimento e pelos efeitos
    criar objetos quando um marco de entropia for atravessado
    verificar ativadores por tempo, proximidade, toque, colisão e entropia
    avaliar condições antes de executar efeitos
    registrar cada evento em um log legível
```

### Efeitos obrigatórios

```text
EFEITO MOVER_HORIZONTAL(objeto, dx, dz)
    objeto.x = objeto.x + dx
    objeto.z = objeto.z + dz

EFEITO MOVER_VERTICAL(objeto, dy)
    objeto.y = objeto.y + dy

EFEITO MOVER_TRIDIMENSIONAL(objeto, dx, dy, dz)
    objeto.x = objeto.x + dx
    objeto.y = objeto.y + dy
    objeto.z = objeto.z + dz

EFEITO VOLTAR_POSICAO_ORIGEM(objeto)
    objeto.x = objeto.posicaoOriginal.x
    objeto.y = objeto.posicaoOriginal.y
    objeto.z = objeto.posicaoOriginal.z

EFEITO GIRAR(objeto, anguloX, anguloY, anguloZ)
    objeto.rotacao.x = objeto.rotacao.x + anguloX
    objeto.rotacao.y = objeto.rotacao.y + anguloY
    objeto.rotacao.z = objeto.rotacao.z + anguloZ

EFEITO MUDAR_FORMA(objeto, novaForma)
    objeto.forma = novaForma

EFEITO MUDAR_COR(objeto, novaCor)
    objeto.cor = novaCor

EFEITO ADICIONAR_ENTROPIA(valor)
    entropia = limitar(entropia + valor, 0, 100)
    verificar se algum marco foi atravessado
    criar o objeto 3D associado a cada marco atravessado

EFEITO REDUZIR_ENTROPIA(valor)
    entropia = limitar(entropia - valor, 0, 100)
    objetos já criados permanecem na cena até o reset

EFEITO CRIAR_OBJETO_ENTROPICO(forma, cor)
    se existirem menos de oito objetos entrópicos:
        criar um objeto 3D com forma, cor e posição próprios
        registrar o objeto na lista de entrópicos
```

Os efeitos podem ser combinados. Por exemplo, mover horizontal e vertical produz movimento tridimensional, e voltar à origem restaura somente a posição, preservando forma, cor e rotação.

### Ativadores obrigatórios

```text
ATIVADOR A_CADA_SEGUNDO(efeito)
    a cada 1 segundo:
        se a condição estiver verdadeira:
            executar efeito

ATIVADOR POR_PROXIMIDADE(efeito, objeto, distanciaX)
    se existir um NPC a até distanciaX do objeto:
        executar efeito com intervalo de proteção

ATIVADOR POR_TOQUE_NPC(efeito, ativador)
    se um NPC encostar no ativador:
        executar efeito ligado ao ativador

ATIVADOR POR_COLISAO_CADEIA(efeito, objetoOrigem, ativador)
    se objetoOrigem ficar próximo ou colidir com o ativador:
        executar efeito ligado a outro efeito na cadeia

ATIVADOR POR_LIMIAR_ENTROPIA(efeito, limite)
    se entropia >= limite e o limiar ainda não foi ativado:
        executar efeito
        marcar o limiar como ativado
    se entropia < limite:
        liberar o limiar para um próximo ciclo

ATIVADOR POR_VARIACAO_ENTROPIA(efeito, delta)
    se entropia - últimaEntropiaRegistrada >= delta:
        executar efeito com intervalo de proteção
        registrar a nova leitura de entropia

ATIVADOR POR_COLISAO_ENTROPICA(efeito, limite, objetoA, objetoB)
    se entropia >= limite E objetoA colidir com objetoB:
        executar efeito com intervalo de proteção
```

O intervalo de proteção evita repetir o mesmo efeito a cada frame.

### Condições obrigatórias

```text
CONDICAO X_NPCS_PROXIMOS(objeto, quantidadeX)
    contar NPCs a até uma distância definida do objeto
    retorne verdadeiro somente quando a quantidade for alcançada

CONDICAO OBJETO_NA_CELULA_VIZINHA(objeto, outroObjeto)
    verificar se outroObjeto ocupa uma célula ao redor de objeto
    retorne verdadeiro ou falso

CONDICAO NPC_COM_OBJETO_NO_INVENTARIO(npc, item)
    ler a ficha de personagem do NPC
    retorne verdadeiro somente se npc.inventario contiver item

CONDICAO ENTROPIA_MINIMA(limite)
    retorne verdadeiro somente quando entropia >= limite
```

### Ciclo de entropia e objetos 3D

A entropia é uma grandeza de 0 a 100%. No idle, cada NPC em movimento contribui com `0,2%` por segundo e a cena base contribui com `0,25%` por segundo; os efeitos E08 e E09 permitem testar geração e dissipação manualmente.

| Marco | Objeto criado | Forma 3D |
|---|---|---|
| 20% | Cristal entrópico | Losango |
| 40% | Prisma caótico | Prisma |
| 60% | Piramide de entropia | Pirâmide |
| 80% | Anel entrópico | Anel |
| 100% | Esfera de caos | Esfera |

Cada travessia de marco para cima cria um objeto com posição, cor e forma próprios. O limite de oito objetos evita crescimento ilimitado da cena. A dissipação reduz somente o medidor; o reset remove os objetos entrópicos e reinicia o ciclo. Os novos wireds são E08–E10, T05–T07 e C04.

## Modo campo de disco

### INÍCIO DO CAMPO

```text
criar campo com gols opostos em x = -6 e x = 6
criar F1 defendendo o gol azul e F2 defendendo o gol laranja
criar ARB no ponto de referência central
criar disco no centro com suporte inicial de impacto 10
criar dois muros laterais com 12 blocos cada e quatro blocos iniciais
criar 18 wireds próprios para movimento, retorno, árbitro, colisão, gol, placar, muro e física
iniciar o modo idle automático somente com esses wireds
```

Os círculos no chão marcam os pontos de referência. F1 e F2 alternam entre atacar e cobrir o próprio gol; ARB permanece central até ser acionado.

### MEIO DO CAMPO

```text
enquanto o campo estiver ativo:
    executar os wireds de eventos pendentes
    avaliar as condições dos wireds idle
    executar os efeitos de ataque, defesa e retorno dos NPCs
    executar os efeitos de busca, carga, entrega e retorno do ARB
    executar FW-DISCO-FISICA para mover o disco e registrar seu trajeto
    executar FW-ENERGIA-FISICA para mover as energias
    detectar colisão ou gol como evento para os wireds correspondentes
    executar FW-COL ou a sequência FW-GOL e atualizar placar, fichas e log
```

Não há IA fixa no idle do campo: os movimentos são efeitos `moverAtaque`, `moverDefesa` e `voltarOrigem` executados por wireds, e as condições decidem quando cada um roda. A colisão combina a normal do contato com a direção de ataque do NPC pelo efeito `rebaterDisco`. A defesa pode dominar o disco e redirecioná-lo ao centro; sem defesa suficiente, o disco apenas rebate. O rastro é limitado a 80 pontos e as energias ativas a 24 para preservar os recursos.

### GOLS, ATRIBUTOS E DISCO

```text
QUANDO a detecção registra um gol:
    FW-GOL-PLACAR executa marcarGol: placar, NPC, atributo, suporte e força do disco
    FW-GOL-MURO executa construirMuro no time que marcou
    FW-GOL-DISCO executa reiniciarDisco no centro
    FW-GOL-ARB executa reiniciarArbitro
    FW-GOL-FIM executa finalizarGol e libera o evento
```

Cada ponto de velocidade aumenta o deslocamento em `0,25`; cada ponto de força aumenta o impacto em `1,1`; cada ponto de defesa melhora a cobertura do gol e a chance de controle do disco. A ficha do NPC e a ficha do disco ficam visíveis no painel lateral.

Os grupos de programas são: `FW-F1/F2-ATK`, `FW-F1/F2-DEF`, `FW-F1/F2-RET`, `FW-ARB-BUSCAR`, `FW-ARB-CARREGAR`, `FW-ARB-ENTREGAR`, `FW-ARB-RET`, `FW-COL`, `FW-GOL-*`, `FW-DISCO-FISICA` e `FW-ENERGIA-FISICA`. A lista completa fica visível no painel **Programação wireds do campo**.

### MUROS, ENERGIA E CORES

```text
FW-COL executa rebaterDisco quando há colisão:
    calcular impacto = força do NPC + movimento
    se impacto <= suporte do disco:
        enviar uma pequena energia do NPC para um bloco construído
    SENÃO:
        acumular a sobrecarga no disco
        redirecionar o excedente para um bloco construído

FW-ENERGIA-FISICA move as energias; quando uma chega a um bloco:
    absorção = mínimo(absorção do bloco, energia recebida)
    dano = energia recebida - absorção
    reduzir HP do bloco e registrar dano, absorção e cor
```

Cada gol constrói um bloco; ao completar os 12 blocos, o muro reserva 10 de entropia futura. As cores indicam o estado: rosa para impacto recente, azul para absorção, verde/amarelo/laranja para dano crescente e cinza para bloco destruído. Cada bloco guarda HP, dano, absorção, impactos e cor própria.

### FIM DO CAMPO

```text
mostrar placar, fichas dos NPCs, ficha do disco e fichas recentes dos blocos
preservar o modo idle automático
permitir pausar, retomar ou reiniciar somente o campo
```

## Estrutura dos wireds

```text
WIRED
    id
    categoria: efeito, ativador ou condição
    alvo
    efeito vinculado
    ativador vinculado
    condição opcional
    intervalo de proteção
    última execução
```

Exemplo de leitura:

```text
SE ativador de toque for satisfeito E condição de inventário for verdadeira:
    executar mover tridimensional no objeto C
    registrar o evento
SENÃO:
    registrar motivo do bloqueio
```

## Quatro temas de teste no HTML

### Tema 1 — Efeitos

Executar movimento horizontal, vertical e tridimensional, retorno à origem, rotação, mudança de forma e mudança de cor nos objetos A, B e C.

### Tema 2 — Ativadores

Testar um efeito a cada segundo, proximidade, toque de NPC e colisão em cadeia entre objetos. Cada ativador deve gerar um evento no log.

### Tema 3 — Condições

Testar condições de NPCs próximos, objeto em célula vizinha, item no inventário de um NPC e entropia mínima. Uma condição falsa deve bloquear o efeito e registrar o motivo.

### Tema 4 — Entropia

Atravessar os marcos de 20%, 40%, 60%, 80% e 100%, conferir as cinco formas 3D, testar os ativadores T05–T07 e verificar o limite de oito objetos. O botão **Testar entropia** executa esse ciclo sem dependências externas.

O modo campo também é testado por simulações automáticas de gols, atributos, rastro, retorno do árbitro, impacto nos blocos e construção completa dos muros. Outro teste remove os wireds idle e confirma que NPCs e disco param de se mover; com os wireds, as execuções são registradas.

## FIM

```text
mostrar relatório de efeitos, ativadores, condições, entropia e objetos criados
preservar a cena no modo idle
permitir reiniciar o cenário e limpar os objetos entrópicos sem recarregar a página
```

O próximo passo pode ser uma versão de digitação: cada evento correto do algoritmo gera uma frase curta para digitar, e o erro de digitação não altera a lógica da engine.

## Abandonware

Os protótipos anteriores de simuladores, jogos, portais, usinas e edições duplicadas foram removidos da árvore ativa. Eles são considerados abandonware e permanecem solamente no histórico Git para consulta, não como base do projeto principal.
