---
name: estilo-mongarde
description: Aplica o estilo visual de Matheus Mongarde (o do ZapFlow OS) em qualquer interface - painel sóbrio em preto, branco e cinza, cartões muito arredondados, menu lateral flutuante, medidores de vidro com acento coral, temas claro e escuro. Use sempre que pedirem "estilo ZapFlow", "estilo Mongarde", "design do zapflow", "igual ao zapflow", ou um redesign/tela nova de dashboard, CRM, sistema financeiro ou painel administrativo "nesse estilo", mesmo sem citar o nome.
---

# Estilo Mongarde

> Estilo criado por **Matheus Mongarde** no [ZapFlow OS](https://github.com/matheusmongarde/zapflow) (licença MIT).
> Esta skill só empacota o trabalho dele. O crédito do visual é dele.

## Antes de codar

1. Abra as imagens de `assets/telas/` que mais parecem com o pedido. Elas são a referência que manda: CSS certo com composição errada não parece o original.
   - `mesa.jpg` menu lateral, cabeçalho, medidores de vidro · `processos.jpg` indicadores, painéis brancos, linha do tempo · `central.jpg` saudação grande e mapa · `conexoes.jpg`, `empresas.jpg`, `construtor.jpg` formulários e listas.
2. Olhe o projeto alvo (framework, CSS atual, Tailwind ou não) e diga em poucas linhas o que vai mudar.
3. Mude só a aparência. Regras de negócio, rotas e dados ficam como estão.

## Instalar

```bash
npm i @fontsource-variable/plus-jakarta-sans @fontsource/ibm-plex-mono lucide-react
```

```ts
import '@fontsource-variable/plus-jakarta-sans';
import '@fontsource/ibm-plex-mono/400.css';
import './mongarde.css';        // tokens, menu, botões, cartões (.k-*)
import './mongarde-vidro.css';  // painel de vidro e medidores (.ci-*), depois do anterior
```

Copie os dois CSS de `assets/` e **mantenha `LICENSE-ZapFlow.txt` e o comentário de crédito** no projeto (é a condição da MIT). Tema escuro: `data-theme="dark"` no `<html>`.

Em projeto Tailwind, leve os tokens (`:root` e `[data-theme='dark']`) para o tema com os mesmos valores, e resolva conflitos com o preflight importando estes CSS depois dele.

## O que faz parecer o original

- **Cor é informação.** Base preta, branca e cinza. Verde, laranja, vermelho e azul só para estado. Sem neon, sem brilho, sem degradê decorativo.
- **Um acento só no painel de vidro:** coral (`--ci-acento`), e apenas para progresso, "agora" e pico.
- **Ação principal é preta** no claro e branca no escuro (`--acao`), em pílula.
- **Raios grandes:** cartões 20 a 26px, painel externo maior, controles 12px, chips 999px.
- **Profundidade suave:** borda quase invisível mais sombra larga e fraca.
- **Tipografia:** Plus Jakarta Sans. Títulos grandes e **leves** (400, letter-spacing negativo); números grandes, `tabular-nums`, com o contexto pequeno e cinza ao lado.
- **Ícones** `lucide-react`, em círculo ou quadrado arredondado neutro.
- **Menu lateral solto** da borda, arredondado; item ativo é bloco escuro inteiro, contadores à direita.
- **Respiro:** grade de 8px, vãos de 12 a 16px, uma coluna central (até ~1280px).

## Peças

| Precisa de | Use |
|---|---|
| Casca | `.app-shell` > `.sidebar` + `.main-area` |
| Menu | `.nav-list` > `.nav-item(.active)` > `.nav-item-left`, `.nav-count` |
| Botões | `.btn`, `.btn-acao`, `.btn-quieto`, `.btn-perigo` |
| Indicadores | `.k-kpis` > `.k-kpi` (`.k-kpi-topo`, `.k-ico.tom-*`, `.k-kpi-rot`, `.k-kpi-valor`, `.k-kpi-sub`, `.is-destaque`) |
| Painel | `.k-painel` > `.k-painel-cab` > `.k-painel-tit` (h3, p) |
| Estado | `.k-pil.tom-ok|alerta|erro|info` |
| Cartões de vidro | dentro de `.ci`: `.ci-cartoes` > `article.ci-cartao` > `header` (`.ci-redondo`, h3, `.ci-seta`), `p.ci-numero` |

`assets/exemplo.html` mostra tudo montado. Em React, `assets/componentes/Kit.tsx` (KPI, painel, gráficos, avatar, pílula, vazio) e `Medidores.tsx` (meio círculo, colunas, pílula, relógio) vêm prontos; ajuste o import de `fotos` (`../../lib/fotos` para `./fotos`).

Falta alguma classe? Procure em `references/original-base.css` e `original-kit.css` (grandes: use grep, não leia inteiros).

## Antes de entregar

- Compare sua tela lado a lado com a imagem de referência (screenshot, se der).
- Confira claro, escuro e largura de celular.
- Não use o nome nem o logo do ZapFlow no produto de destino.
- Informe na entrega: estilo de Matheus Mongarde (ZapFlow OS, MIT).
