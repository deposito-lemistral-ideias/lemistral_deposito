# lemistral_deposito

Deposito só do Le Mistral não utilizar sem manter organizado

## Engine própria de algorithmes e lógica

O projeto principal agora é uma engine simples para treinar algoritmos, lógica de programação e digitação. A fonte de verdade é [ALGORITHM.md](ALGORITHM.md), com início, meio e fim, efeitos, ativadores e condições de wireds em planos 3D.

O teste é [index.html](index.html), um arquivo HTML offline sem dependências. Ele abre no modo **Campo de disco**, com jogo automático de gols, fichas, árbitro e muros; o botão **Laboratório** preserva os testes de wireds, entropia e objetos 3D. A interface usa panels de vidro, fundo escuro e detalhes neon inspirados na referência enviada, tudo em CSS e Canvas offline, sem Tailwind, Three.js ou fontes externas. Sprites ASCII art e pixel art podem ser introduzidos depois sem alterar o algoritmo.

### Estrutura ativa

- `ALGORITHM.md` — algoritmo-raiz e limite de legibilidade.
- `index.html` — ambiente 3D de teste.
- `README.md` — Este documento e o manual de GitHub como apêndice.
- `.gitignore` — artefatos locais básicos.
- `LICENSE` — licença do projeto.

### Limite inicial

Um HTML, um algoritmo-raiz, no máximo 21 wireds no laboratório, três objetos-base, três NPCs, três mobs e até oito objetos entrópicos simultâneos. O campo usa dois gols, dois defensores, um árbitro, um disco, 18 wireds próprios e dois muros de 12 blocos. A legibilidade segue lições incrementais como as de freeCodeCamp e The Odin Project, sem copiar código.

### Ciclo de entropia

- O medidor varia de 0% a 100% e cresce no idle com o movimento dos NPCs.
- Os marcos de 20%, 40%, 60%, 80% e 100% criam, respectivamente, losango, prisma, pirâmide, anel e esfera.
- **Gerar entropia** adiciona 20%; **Testar entropia** percorre todos os marcos.
- E08 gera entropia, E09 a dissipa e E10 cria um objeto entrópico manual.
- T05 reage ao limiar, T06 ao crescimento e T07 a uma colisão com entropia suficiente; C04 testa uma condição de entropia mínima.
- O limite de oito objetos evita crescimento ilimitado. O reset limpa os objetos entrópicos e reinicia o medidor.

### Campo de disco

- O campo abre em idle automático com dois gols opostos, pontos de referência, **F1**, **F2** e **ARB**.
- O idle não usa IA fixa: 18 wireds próprios para ataque, defesa, retorno, árbitro, colisão, gol, placar, muro, disco e energias. A lista fica no painel **Programação wireds do campo**.
- Sem os wireds idle, NPCs e disco não se movem; a física do disco e das energias também é executada por `FW-DISCO-FISICA` e `FW-ENERGIA-FISICA`.
- O disco segue a direção da colisão e deixa um rastro tracejado no chão. Se ficar parado por dez segundos fora do centro, ARB vai até ele e o leva ao centro.
- Cada gol soma no placar, adiciona um ponto de **velocidade**, **força** ou **defesa** na ficha do NPC e constrói um bloco no muro do time que marcou.
- O disco tem suporte, impacto, sobrecarga, força e controle próprios. O excedente de impacto e as descargas dos NPCs atingem blocos com energia.
- Cada bloco guarda HP, dano, absorção e cor: rosa = impacto; azul = absorção; verde/amarelo/laranja = dano crescente; cinza = destruído.
- Ao completar um muro de 12 blocos, são reservadas 10 de entropia futura. O painel lateral mostra placar, fichas e eventos; **Reset** reinicia o modo atual.

### Abandonware

Os protótipos anteriores de jogos, portais, usinas e edições duplicadas foram removidos da árvore ativa. Eles ficam apenas no histórico Git como abandonware e não são a base do projeto principal.

## Manual de termos, dicionário e glossário para leigos

Este manual explica, sem exigir conhecimento avançado, como criar um projeto no GitHub, baixar seu conteúdo de forma organizada e usar esse conteúdo em uma máquina virtual. Os comandos usam `SEU_USUARIO` e `SEU_REPOSITORIO` como exemplo. Troque pelos nomes reais antes de executar.

### 1. Glossário rápido

| Termo | Explicação simples |
|---|---|
| Git | Programa que registra e controla as versões dos arquivos no seu computador. |
| GitHub | Site que hospeda repositórios Git e permite colaboração pela internet. |
| Repositório | Pasta de um projeto no GitHub, com arquivos, histórico e configurações. |
| Projeto | Conjunto de arquivos, códigos, documentos e recursos de uma ideia. |
| Commit | Registro de uma alteração feita nos arquivos, com uma mensagem de explicação. |
| Branch ou ramo | Linha de trabalho separada dentro do repositório. |
| Main ou master | Branch principal do projeto; os nomes podem variar conforme a configuração. |
| Clone | Cópia local do repositório feita no computador ou na máquina virtual. |
| Fork | Cópia de um repositório para a sua conta no GitHub, usada para sugerir mudanças. |
| Push | Envio de commits locais para o repositório remoto. |
| Pull | Busca de alterações do repositório remoto para o seu computador. |
| Pull Request ou PR | Pedido de revisão para incorporar alterações de uma branch a outra. |
| Issue | Problema, dúvida ou tarefa registrada no GitHub. |
| README | Arquivo de orientações que explica o projeto e como executá-lo. |
| ZIP | Arquivo compactado que guarda vários arquivos em um único download. |
| Extrair ou descompactar | Ação de abrir um ZIP e separar seus arquivos nas pastas. |
| Terminal | Tela de comandos de texto, também chamada de console ou prompt. |
| SSH | Forma segura de conectar-se a um servidor ou repositório com chaves. |
| ISO | Imagem de instalador de um sistema operacional. |
| Máquina virtual ou VM | Computador simulado dentro de outro computador, com seu próprio sistema operacional. |
| VMware | Programa de virtualização para criar e executar VMs. |
| VirtualBox | Outra opção de virtualização para criar VMs. |
| PlayOnLinux | Ferramenta de compatibilidade para aplicativos Windows no Linux; não é uma VM completa. |
| Branch protection | Regra que impede alterações indevidas em branches importantes. |

#### Dicionário de comandos essenciais

| Comando | Para que serve |
|---|---|
| `git clone` | Baixa uma cópia do repositório para o computador. |
| `git switch -c` | Cria e entra em uma nova branch. |
| `git status` | Mostra arquivos alterados e pendentes. |
| `git add` | Separa arquivos para o próximo commit. |
| `git commit` | Registra as alterações com uma mensagem. |
| `git push` | Envia commits para o repositório remoto. |
| `git pull` | Traz alterações do repositório remoto. |
| `git archive` | Cria um arquivo compactado com o conteúdo versionado. |
| `git branch -a` | Lista branches locais e remotas. |
| `unzip` | Extrai um arquivo ZIP no Linux. |
| `Expand-Archive` | Extrai um arquivo ZIP no PowerShell. |

### 2. Git não é a mesma coisa que GitHub

Git funciona nos seus arquivos locais. O GitHub guarda o repositório na internet e oferece recursos de colaboração. Para baixar um projeto, você pode usar somente o site do GitHub; para modificar e enviar mudanças, normalmente use Git no terminal.

### 3. Criar um projeto no GitHub

1. Entre na sua conta no GitHub.
2. Clique em **New repository** ou **Novo repositório**.
3. Dê um nome curto ao repositório, escolha público ou privado e marque a criação de um README, se desejar.
4. Clique em **Create repository**.
5. Para trabalhar no computador, faça o clone:

```bash
git clone https://github.com/SEU_USUARIO/SEU_REPOSITORIO.git
cd SEU_REPOSITORIO
```

6. Crie uma branch para a primeira alteração:

```bash
git switch -c minha-primeira-alteracao
```

7. Edite os arquivos e verifique o que mudou:

```bash
git status
```

8. Registre a alteração:

```bash
git add README.md
git commit -m "Adiciona instruções iniciais"
git push -u origin minha-primeira-alteracao
```

9. Abra uma **Pull Request** na página do repositório no GitHub para solicitar a revisão da mudança.

Se preferir não usar o terminal, o editor de arquivos do próprio GitHub permite criar e modificar arquivos pela web.

### 4. Baixar o conteúdo de forma organizada

#### Opção A: baixar pelo site do GitHub

1. Abra o repositório.
2. Clique em **Code**.
3. Clique em **Download ZIP**.
4. Salve o arquivo na pasta de downloads.
5. Extraia o ZIP em uma pasta própria, como `downloads/github/SEU_REPOSITORIO`.

O GitHub oferece o ZIP do repositório completo. Para baixar somente uma pasta, baixe o repositório e separe a pasta desejada depois da extração.

#### Opção B: fazer um clone somente da versão atual

```bash
git clone --depth 1 https://github.com/SEU_USUARIO/SEU_REPOSITORIO.git
```

Esta opção baixa o estado atual sem todo o histórico. É útil quando você só quer usar os arquivos.

#### Opção C: gerar um ZIP a partir de um clone local

Dentro da pasta do repositório:

```bash
git archive --format=zip --output=conteudo-do-projeto.zip HEAD
```

O arquivo será criado com os arquivos versionados pelo Git.

#### Extrair no Linux

```bash
mkdir -p downloads/github/SEU_REPOSITORIO
unzip conteudo-do-projeto.zip -d downloads/github/SEU_REPOSITORIO
```

#### Extrair no Windows PowerShell

```powershell
New-Item -ItemType Directory -Force -Path .\downloads\github\SEU_REPOSITORIO
Expand-Archive -Path .\conteudo-do-projeto.zip -DestinationPath .\downloads\github\SEU_REPOSITORIO
```

### 5. Usar o conteúdo em uma VM no VMware

VMware permite instalar um sistema operacional completo dentro do seu computador. Para este objetivo, um Linux como Ubuntu é uma escolha comum.

1. Instale o VMware Workstation, VMware Fusion ou uma versão compatível.
2. Crie uma **New Virtual Machine**.
3. Escolha a instalação típica e forneça a ISO do sistema operacional.
4. Inicie a VM e conclude a instalação do sistema.
5. Dentro da VM Linux, instale Git e descompactador:

```bash
sudo apt update
sudo apt install -y git unzip
```

6. Crie pastas de organização:

```bash
mkdir -p ~/downloads/github ~/downloads/backups
```

7. Baixe o ZIP pelo navegador da VM e mova-o para `~/downloads/backups`, ou faça o clone diretamente:

```bash
cd ~/downloads/github
git clone --depth 1 https://github.com/SEU_USUARIO/SEU_REPOSITORIO.git
```

8. Se você baixou um ZIP, extraia em uma pasta separada:

```bash
cd ~/downloads/backups
unzip SEU_REPOSITORIO.zip -d ~/downloads/github/SEU_REPOSITORIO
```

9. Leia o README do projeto antes de executar arquivos ou scripts.

Você também pode usar pastas compartilhadas entre o computador principal e a VM, configuradas no VMware, para transferir os arquivos sem baixar novamente dentro da VM.

### 6. E o PlayOnLinux?

PlayOnLinux não é uma máquina virtual completa. Ele serve principalmente para instalar e executar aplicativos Windows no Linux com compatibilidade. Ele não substitui o VMware ou o VirtualBox para instalar um sistema operacional virtual.

Para baixar e organizar um repositório GitHub, o caminho mais simples é usar o navegador ou o Git no Linux principal. Se a intenção for executar um aplicativo Windows específico, use o PlayOnLinux somente como complementar e consulte a compatibilidade do aplicativo.

### 7. Usar em VirtualBox ou outro SO virtual

O procedimento é parecido:

1. Crie uma VM no VirtualBox ou no programa escolhido.
2. Instale um sistema operacional Linux.
3. Abra o terminal dentro da VM.
4. Instale Git e `unzip`, se necessário.
5. Baixe o repositório ou o ZIP.
6. Organize os arquivos em `downloads/github` e mantenha os backups em `downloads/backups`.

### 8. Estrutura de pastas recomendada

```text
downloads/
  github/
    SEU_REPOSITORIO/
  backups/
    SEU_REPOSITORIO.zip
```

Assim, os arquivos extraídos ficam separados dos pacotes originais de backup.

### 9. Problemas comuns

- **Repositório não encontrado:** confira o nome, a conta e as permissões de acesso.
- **Branch não encontrada:** use `git branch -a` para listar as branches disponíveis.
- **Erro de `unzip`:** instale o pacote de descompactação no sistema.
- **Caminho com espaços:** use aspas nos comandos.
- **Conteúdo privado:** faça login com uma conta que tenha acesso.
- **Segurança:** não publique senhas, tokens, arquivos `.env` ou chaves privadas.

### 10. Checklist rápido

- [ ] Entendi a diferença entre Git e GitHub.
- [ ] Criei ou identifiquei o repositório.
- [ ] Escolhi baixar um ZIP ou fazer um clone.
- [ ] Extraí o conteúdo em uma pasta organizada.
- [ ] Usei VMware, VirtualBox ou outra VM para o sistema virtual.
- [ ] Li o README antes de executar o projeto.
- [ ] Mantive backups e arquivos sensíveis separados.
