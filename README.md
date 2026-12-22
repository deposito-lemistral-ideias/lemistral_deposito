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

## Trilha autodidata de Ciências da Computação — referência brasileira

O arquivo enviado aponta para a coleção [Made in Brazil](https://github.com/collections/made-in-brazil), que inclui o repositório [Universidade-Livre/ciencia-da-computacao](https://github.com/Universidade-Livre/ciencia-da-computacao). O curso se apresenta como “um caminho para a educação autodidata em Ciência da Computação” e oferece materiais em português.

> A grade é geral; os três módulos abaixo são aplicações práticas desse conteúdo, não disciplinas isoladas.

### Links gerais do curso

- [Currículo e grade](https://github.com/Universidade-Livre/ciencia-da-computacao#curr%C3%ADculo)
- [Git e GitHub](https://github.com/Universidade-Livre/ciencia-da-computacao#git-e-github)
- [Git e Github para Iniciantes](https://www.youtube.com/playlist?list=PLlAbYrWSYTiPA2iEiQ2PF_A9j__C4hi0A)
- [Desenvolvimento Web](https://github.com/Universidade-Livre/ciencia-da-computacao/blob/main/specializations/web_development.md)
- [CyberSecurity](https://github.com/Universidade-Livre/ciencia-da-computacao/blob/main/specializations/cybersecurity.md)

### 1. Manter o relatório real de logs

**Prática:** criar eventos estruturados com data, origem, nível e mensagem; salvar em um banco simples; criar filtros e exportação JSON/CSV.

**No curso brasileiro:**

- [Debuggando JavaScript](https://www.youtube.com/playlist?list=PLg2lQYZDBwORqALpRkVPXEdgOloQz8sux): logs e DEV Tools.
- [Banco de Dados](https://www.youtube.com/watch?v=pmAxIs5U1KI&list=PLxI8Can9yAHeHQr2McJ01e-ANyh3K0Lfq): persistência dos eventos.
- [Curso Básico REST APIs](https://www.youtube.com/playlist?list=PL3B-OV5dZTqbaLi1f2UmXEWbcx9WyYaTX): API do relatório.

**Profissões e entrega freelancer:** front-end para a tela, back-end para API e banco, QA para validação; pacote “dashboard de logs com filtros e exportação”.

### 2. Receber comentários fictícios do frame 3

**Prática:** usar `postMessage`, validar a origem (`origin`) e o formato JSON, limitar envios e marcar cada item com `ficticio: true`. Testar entradas inválidas sem executá-las.

**No curso brasileiro:**

- [Desenvolvimento Web](https://github.com/Universidade-Livre/ciencia-da-computacao/blob/main/specializations/web_development.md): HTML, CSS, JavaScript, DOM, Node.js e APIs.
- [Curso Básico REST APIs](https://www.youtube.com/playlist?list=PL3B-OV5dZTqbaLi1f2UmXEWbcx9WyYaTX): comunicação por API.
- [CyberSecurity](https://github.com/Universidade-Livre/ciencia-da-computacao/blob/main/specializations/cybersecurity.md): segurança e validação.

**Profissões e entrega freelancer:** front-end, back-end e QA/segurança; pacote “módulo de comentários simulados com validação e moderação”.

### 3. Agregar orientações e enviar uma decisão simulada

**Prática:** pontuar ações permitidas, aplicar prioridade e desempate, registrar a decisão e enviar somente comandos autorizados, sempre identificados como simulada.

**No curso brasileiro:**

- [Linguagens de Programação](https://www.youtube.com/watch?v=xfDdxqbkiSQ&list=PLnzT8EWpmbka4KukGR184tifzqcuq_ZDv): fundamentos de programação.
- [Estruturas de Dados](https://www.youtube.com/watch?v=0hT3EKGhbpI&list=PLndfcZyvAqbofQl2kLLdeWWjCcPlOPnrW): organização dos dados.
- [Algoritmos em Grafos](https://www.youtube.com/watch?v=fjOiu6CD5pc&list=PLrPn-zKAOzUzKdPqFNF52g-i9p1f-vmsk): caminhos e labirinto.
- [Análise de Algoritmos](https://www.youtube.com/watch?v=_HBTCUNPxOg&list=PLncEdvQ20-mgGanwuFczm-4IwIdIcIiha): comparação e eficiência das regras.

**Profissões e entrega freelancer:** back-end ou full-stack para o motor de regras e QA para os testes; pacote “motor de decisão simulada com regras auditáveis”.

## Roteiro sugerido

1. Semanas 1–2: HTML, CSS, JavaScript e Git.
2. Semanas 3–4: eventos, APIs e `postMessage`.
3. Semanas 5–6: back-end e banco de dados.
4. Semanas 7–8: logs, validação e segurança.
5. Semanas 9–10: algoritmos, regras e testes.
6. Semanas 11–12: projeto final com README, diagrama, demonstração e testes.
