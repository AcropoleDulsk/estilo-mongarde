# Modo vitrine

Para página de divulgação. Inspirado em [deidegraca.com.br](https://deidegraca.com.br), de Matheus Mongarde. O código e os bonecos daqui são próprios: **não copie os personagens, textos, imagens ou arquivos do site dele**. Crie a turma do projeto do usuário.

Exemplo completo no repositório: `exemplos/vitrine.html`. Comece por ele.

## O que faz parecer

- **Topo chapado em uma cor só**, a do projeto, com texto quase preto do mesmo matiz. Onda embaixo, e o resto da página quase preto (`#08080a`).
- **Título enorme e curto** em Passion One 900, entrelinha 0.88. Duas linhas, com ponto final. Texto corrido em Source Sans 3.
- **Frase falada e bem-humorada**, sem jargão. Uma ideia por seção.
- **O produto se prova na página:** a demo funciona de verdade, sem cadastro. Print não substitui.
- **Mascote sentado na borda da demo**, que pula quando a pessoa termina.
- **Poucas peças:** pílulas, cartões chapados sem borda, dourado só na ação principal fora do topo.

## Montar

1. Copie `desfile.js`, `vitrine.js` e `vitrine.css`. Ponha `class="vt"` no `<body>` e carregue as fontes Passion One (700, 900) e Source Sans 3 (400, 600, 700).
2. Defina `--vt-cor` e `--vt-tinta` no `<body>`. Contraste mínimo entre as duas: 4.5:1.
3. Carregue `desfile.js` antes de `vitrine.js`.

| Peça | Como |
|---|---|
| Entrada ao rolar | `class="vt-entra"`, atraso com `style="--i:1"` |
| Palavra riscada que vira outra | `<span class="vt-vira" data-novo="certa.">no chute.</span>` |
| Abas | `.vt-abas` com `role="tab"` e `aria-controls` |
| Demo jogável | `MongardeVitrine.demo(caixa, opções)` |
| Desfile com barra de escolha | `MongardeVitrine.rua(seção, { itens })` |
| Foto do boneco (PNG transparente) | `await MongardeDesfile.retrato(item, { tamanho, giro, feliz })` |
| Boneco comemorando | `festa(id)`, no retorno de `rua` ou `criar` |

## Bonecos

```js
{ id: 'bipe', nome: 'Bipe', selo: 'novo', texto: 'O robô que responde os clientes.', link: '/bipe',
  cor: '#3f83f0', forma: 'cubo', rosto: 'tela', acessorio: 'antena' }
```

- `forma`: `cubo`, `bola`, `gota`, `torre`
- `rosto`: `olhos` (padrão), `feliz`, `pisca`, `tela` (robô, com visor aceso)
- `acessorio`: `antena`, `folha`, `fone`, `bone`

Dê a cada um cor e silhueta diferentes. De 5 a 14 itens fica bom; com menos de 8 a turma se repete para fechar a volta. Forma nova: acrescente em `FORMAS` (largura, altura, profundidade e expoente: 2 é esfera, maior é mais quadrado).

Eles andam sozinhos, piscam, olham para o mouse, acenam e pulam ao ser escolhidos. Dá para arrastar, clicar ou usar o teclado.

## Demo

Escolha a tarefa mais comum do produto e deixe a pessoa fazê-la em até um minuto. `passos` são as etapas, `vezes` quantas repetições, `ajustes` os números que ela muda, `soma` o que entra no placar e `pausa` a tela de contagem (opcional). Use dados inventados e diga que são de exemplo.

## Cuidados

- O Three.js (MIT) vem do jsDelivr só quando o desfile se aproxima da tela. O `retrato` baixa na hora: em produção, gere a foto uma vez, salve em WebP e use o arquivo.
- Com Three.js instalado no projeto, passe `three: await import('three')` e nada vem de fora. Com CSP, libere o domínio ou use essa opção.
- Em React, crie dentro de `useEffect` com `MongardeDesfile.criar` e chame `destruir()` na limpeza.
- O desfile pausa fora da tela, reduz a qualidade em aparelho lento, fica parado com `prefers-reduced-motion` e vira lista de nomes sem WebGL. Não remova isso.
- Na entrega, informe: inspirado no estilo de Matheus Mongarde (deidegraca.com.br).
