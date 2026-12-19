# Bazar Wireds Suite

Pacote instalavel leve para GNU/Linux: 3 apps HTML offline + 4 scripts Bash
(cadastro CLI com formulario e timer, instalador de dependencias com FAQ
dinamico, launcher sem Python e orquestrador unico).

## Estrutura

- `bazar-digital.html` — vitrine de servicos (usa Tailwind/Fonte via CDN: sem
  internet o conteudo abre, mas o layout perde o estilo).
- `indice-projetos.html` — indice offline de 41 projetos open source brasileiros
  no GitHub, com busca e filtros.
- `wireds-lab.html` — laboratorio de wireds em 4 frames + reserva (offline).
- `01_cadastro_cli.sh` — formulario CLI de cadastro; gera `cadastro.csv` e um
  timer de 15:00 que acelera a cada campo validado (-60s por campo).
- `02_instalar_deps.sh` — detecta o gerenciador de pacotes (apt, dnf, pacman,
  zypper, apk), explica o pacote de backend leve antes de instalar (somente com
  confirmacao) e gera `FAQ_GERADO.md` a partir do `cadastro.csv`.
  Use `--faq` para gerar apenas o FAQ, sem pergunta de instalacao.
- `03_launcher_sem_python.sh` — abre cada HTML em janela isolada usando surf,
  epiphany, falkon, qutebrowser, luakit ou Chromium `--app`. Nao usa Firefox
  como fallback.
- `install.sh` — orquestrador unique dos tres passos.

## Como executar

```bash
cd bazar-wireds-suite
chmod +x ./*.sh   # ou simplesmente: bash install.sh
bash install.sh
```

Permissao de leitura/escrita nao basta: scripts .sh precisam de execucao (+x),
ou serem invocados explicitamente via `bash nome.sh`.

## Verificacoes pos-instalacao

1. O cadastro CLI inicia e exibe o timer `15:00`; apos preencher, `cadastro.csv`
   existe e tem tamanho maior que zero.
2. `FAQ_GERADO.md` existe e lista os cadastros.
3. O launcher abre uma janela isolada do app escolhido (ou exibe mensagem de
   erro clara se nenhum backend compativel estiver instalado).

## FAQ rapido

- **Permission denied?** Falta o bit de execucao: `chmod +x ./*.sh`.
- **Launcher nao acha os arquivos?** Os nomes sao simples e fixes: não renomeie
  `bazar-digital.html`, `indice-projetos.html` e `wireds-lab.html`.
- **Nenhum backend leve?** Instale `epiphany` (ou surf/Chromium) com seu
  gerenciador de pacotes; o script 02 oferece a instalacao mediante confirmacao
  (pode pedir senha sudo).
- **Distro imutavel ou sem sudo?** Instale o backend manualmente e rode o
  launcher direto.
- **Bazar sem estilo offline?** E esperado: Tailwind e a fonte vem de CDN.
