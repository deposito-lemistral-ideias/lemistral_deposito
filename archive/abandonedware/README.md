# Archive / Abandonedware

Projetos inacabados, notas de conversa e materiais considerados **fora da linha principal** do deposito.
Nada aqui deve ser tratado como codigo pronto para uso: esta preservado para referencia futura ou para
eventual recuperacao, nao para execucao.

Cada arquivo `.md` e a **transcricao em texto (OCR)** do PDF original enviado pelo usuario. O PDF original
nao esta versionado; em varios deles as linhas longas do codigo aparecem **truncadas** na impressao original,
entao o texto extraido pode estar incompleto e nao deve ser compilado nem executado sem revisao.

## Itens preservados

| Arquivo | Original | Status | Observacoes |
| --- | --- | --- | --- |
| `fusos-horarios.md` | Fusos Horários Próximos a 12_33 | Descartavel / sem projeto | Lista de fusos horarios; nenhum conteudo de codigo. |
| `guia-convencao-bruxas.md` | Guia da Convenção de Bruxas | Fora de escopo | Guia do evento de Paranapiacaba; sem relacao com desenvolvimento. |
| `jogo-3d-andares-encaixados.md` | Jogo 3D de Andares Encaixados | Projeto inacabado | GDD de jogo 3D (Three.js/Canvas). O codigo estava em artefatos externos do Gemini e **nao foi incluído**. |
| `jogo-rpg-3d-otimizado.md` | Jogo RPG 3D Otimizado | Projeto inacabado | Engine RPG 3D "Time of Doom" em HTML/JS. Codigo em PDF com **linhas truncadas**; extrair e revisado antes de reusar. |
| `pendrive-disk-operational-system.md` | Pendrive_Disk_Operational_System | Notas mistas / inacabado | Contem refatoracao segura do mouse tracker (sem `eval`/`source`, `flock`, systemd) e notas sobre kernel custom + LiveRAM (`toram`, `localmodconfig`). Conteudo de conversa, scripts sem testes. |
| `criacao-mapas-ia-2d.md` | Criação de Mapas e IA 2D | Projeto inacabado | 203 paginas de conversa sobre jogo 2D com IA de labirinto em Canvas. Codigo em PDF, potencialmente truncado. |
| `offline-llm-intranet-kiwix.md` | Offline LLM Intranet Kiwix Integration | Projeto experimental inacabado | Integracao Kiwix + LLM local no Debian e scripts de RPG/BBS em Bash com **erros de sintaxe**. Trecho util como referencia: servico systemd do `kiwix-serve`. |

## Criterio de arquivamento

Um item entra aqui quando:

- nao tem relacao com o pet virtual nem com as referencias uteis de `referencias/`;
- e um rascunho, conversao de IA ou projeto cujo codigo nao pode ser validado;
- ou esta obsoleto/descontinuado ("abandonedware").

Para reativar um item, abra uma issue descrevendo o objetivo e revise o codigo antes de executa-lo.
