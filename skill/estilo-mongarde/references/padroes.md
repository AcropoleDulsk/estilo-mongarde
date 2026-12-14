# Padrões de composição

## Página
`.app-shell` (grade 274px + 1fr) > `.sidebar` + `.main-area`. Cabeçalho: título grande à esquerda, data em chip, ações redondas e um botão `.btn-acao` à direita. Abaixo: abas `.segmentado` centradas, linha de `.k-kpis`, depois painéis `.k-painel`.

## Qual superfície usar
- **Branca** (`.k-kpi`, `.k-painel`): listas, tabelas, formulários, telas de trabalho.
- **Vidro** (`.ci` + `.ci-cartao`): tela inicial e resumo do dia. Saudação grande (`.ci-titulo`) e medidores.
- **Pastel** (`.k-kpi.is-pastel.tom-*`): poucos destaques grandes. Não misture muitos na mesma tela.

## Peças e marcação
| Peça | Marcação |
|---|---|
| Abas | `.segmentado` > `button(.active)` com ícone 14 |
| Filtro | `.chip(.active)` |
| Janela | `.pn-modal-fundo` > `.pn-modal` > `.pn-modal-topo` (h3 + fechar) |
| Painel lateral | `.gaveta.gaveta-direita` > `.gaveta-cabeca`, `.gaveta-corpo` |
| Aviso flutuante | `.aviso-flutuante` |
| Conversa | `.chat-msg(.is-minha)` > `.chat-balao` > `p`, `time` |
| Calendário | `.cal-mes`, `.cal-grade`, `.cal-dia` · equipe: `.eqc-*` |
| Linha do tempo (Gantt) | `.gtt-*` |
| Funil | `.kb-*` |
| Vazio | `.k-vazio` com ícone grande e uma frase |

Para marcação completa de uma peça, abra a tela original em `assets/codigo-telas/` (ex.: `KanbanModule.tsx` funil, `AgendaModule.tsx` calendário, `ChatInterno.tsx` conversa, `FinanceModule.tsx` e `FinanceCharts.tsx` financeiro, `ProcessosModule.tsx` Gantt, `AuthGate.tsx` login, `OnboardingWizard.tsx` primeiros passos).

## Movimento
`assets/componentes/animacoes.ts` e `AosPoucos.tsx`. Curtas (120 a 200ms) nos controles, ~0.7s nos medidores com `cubic-bezier(0.2, 0.8, 0.2, 1)`. Respeite `prefers-reduced-motion`.

## Textos
Frases curtas e diretas, em português comum. O número primeiro, o contexto pequeno ao lado ("R$ 96 mil" + "3 contas").

## Ajuste conhecido
No tema escuro, o rótulo dos cartões `.is-pastel` fica apagado. Se usar, acrescente:
```css
[data-theme='dark'] .k-kpi.is-pastel :is(.k-kpi-rot, .k-kpi-sub, .k-ico) { color: #111318; }
```
