# lemistral_deposito
Deposito só do Le Mistral não utilizar sem manter organizado

## Protótipos do labirinto e do agregador simulado

- [index.html](index.html): página com os três frames e a ponte de mensagens.
- [labirinto-sistemico-idle.html](labirinto-sistemico-idle.html): frame 1, com o jogo idle e os logs.
- [assistente-npc.html](assistente-npc.html): frame 2, com relatório, agregação e decisão simulada.
- [visitantes.html](visitantes.html): frame 3, com espectadores e NPCs fictícios.

> Os comentários do frame 3 e as decisões do frame 2 são fictícios. O protótipo não controla jogadores nem integra-se a jogos reais.

## Orçamento fictício em BRL

> Estimativa educacional para planejamento, não cotação de mercado nem garantia de preço. Os valores podem mudar conforme stack, volume de dados, segurança, deploy e integrações.

| Escopo | Horas realistas | Faixa ilustrativa de cobrança |
| --- | ---: | ---: |
| Protótipo visual melhorado, sem persistência real | 16–24h | R$ 1.500–R$ 4.000 |
| MVP dos três itens, com API, armazenamento simples e testes | 48–84h | R$ 6.000–R$ 15.000 |
| Versão de produção, com autenticação, deploy e monitoramento | 120–200h | R$ 20.000–R$ 50.000+ |

Composição estimada do MVP:

- **Front-end:** 12–20h para o relatório, os comentários e o status da decisão.
- **Back-end:** 20–32h para APIs, logs, agregação e regras.
- **Análise, testes, documentação e integração:** 16–32h.

Referências horárias apenas ilustrativas: júnior R$ 40–70/h, pleno R$ 70–120/h e sênior R$ 120–180/h. Exemplo: `60h × R$ 100 = R$ 6.000`; com 25% para reunião, documentação, revisões e imprevistos, o valor seria R$ 7.500. Impostos, contrato e custos operacionais devem ser definidos separadamente.

A cobrança não deve ser apenas “por três iframes”. O valor está em coletar logs, validar mensagens, identificar conteúdo fictício, agregar orientações, limitar comandos, registrar decisões e testar entradas inválidas.

## Trilha autodidata de Ciências da Computação

Referência principal: [Open Source Society University — Computer Science](https://github.com/ossu/computer-science), um currículo gratuito para estudo autodidata. Os links abaixo apontam diretamente para as partes do currículo onde cada tema aparece.

### Base comum

- [Intro CS](https://github.com/ossu/computer-science#intro-cs): programação básica, estruturas de dados e algoritmos.
- [Core programming](https://github.com/ossu/computer-science#core-programming): design, testes e qualidade de programa.
- [CS Tools](https://github.com/ossu/computer-science#cs-tools): terminal, shell, linha de comando e versionamento.
- [Core theory](https://github.com/ossu/computer-science#core-theory): algoritmos, busca, grafos e estruturas de dados.
- [Core applications](https://github.com/ossu/computer-science#core-applications): REST, bancos relacionais e engenharia de software.
- [Core security](https://github.com/ossu/computer-science#core-security): segurança, design seguro e programação defensiva.
- [Final project](https://github.com/ossu/computer-science#final-project): projeto prático para consolidar e demonstrar conhecimento.

### 1. Manter o relatório real de logs

**Prática:** criar eventos estruturados com data, origem, nível e mensagem; salvar em um banco simples; criar filtros e exportação JSON/CSV.

**No currículo OSSU:**

- [Core applications](https://github.com/ossu/computer-science#core-applications): REST, modelos de dados e bancos relacionais.
- [Core systems](https://github.com/ossu/computer-science#core-systems): protocolos de rede e comunicação.
- [Advanced programming](https://github.com/ossu/computer-science#advanced-programming): depuração e testes de software.

**Profissões e entrega freelancer:** front-end para a tela, back-end para API e banco, QA para validação; pacote “dashboard de logs com filtros e exportação”.

### 2. Receber comentários fictícios do frame 3

**Prática:** usar `postMessage`, validar `origin` e o formato JSON, limitar envios e marcar cada item com `ficticio: true`. Testar payloads inválidos sem executá-los.

**No currículo OSSU:**

- [Core applications](https://github.com/ossu/computer-science#core-applications): APIs REST e especificações de software.
- [Core security](https://github.com/ossu/computer-science#core-security): ameaças, design seguro e programação defensiva.
- [Advanced Information Security](https://github.com/ossu/computer-science#advanced-information-security): segurança web e desenvolvimento seguro.

**Profissões e entrega freelancer:** front-end, back-end e QA/segurança; pacote “módulo de comentários simulados com validação e moderação”.

### 3. Agregar orientações e enviar uma decisão simulada

**Prática:** pontuar ações permitidas, aplicar prioridade e desempate, registrar a decisão e enviar somente comandos autorizados, sempre identificados como simulada.

**No currículo OSSU:**

- [Intro CS](https://github.com/ossu/computer-science#intro-cs): lógica básica e algoritmos.
- [Core programming](https://github.com/ossu/computer-science#core-programming): design para teste e requisitos.
- [Core theory](https://github.com/ossu/computer-science#core-theory): estruturas de dados, grafos e algoritmos.
- [Final project](https://github.com/ossu/computer-science#final-project): projeto integrado para demonstrar as habilidades.

**Profissões e entrega freelancer:** back-end ou full-stack para o motor de regras e QA para os testes; pacote “motor de decisão simulada com regras auditáveis”.

## Roteiro sugerido

1. Semanas 1–2: HTML, CSS, JavaScript e Git.
2. Semanas 3–4: eventos, APIs e `postMessage`.
3. Semanas 5–6: back-end e banco de dados.
4. Semanas 7–8: logs, validação e segurança.
5. Semanas 9–10: algoritmos, regras e testes.
6. Semanas 11–12: projeto final com README, diagrama, demonstração e testes.
