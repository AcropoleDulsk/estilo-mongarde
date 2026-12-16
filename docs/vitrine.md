# Como usar o modo vitrine

Landing page com bonecos 3D e demos que a pessoa usa na hora. Dá para pedir à IA ou montar à mão.

![Bonecos andando](../previews/vitrine-animada.gif)

## Pedir à IA

[Instale a skill](../README.md#instalar) e, na pasta do seu projeto, peça assim no Claude Code:

```
/estilo-mongarde faz uma landing no modo vitrine para minha barbearia.
Cor verde. Três robozinhos: Agenda, Caixa e Lembrete.
Demo: a pessoa conversa com o atendimento e marca um horário.
```

No Codex, troque `/estilo-mongarde` por `$estilo-mongarde`. Diga sempre **o que você vende, a cor, quem são os bonecos e o que a pessoa faz na demo**.

## Ver os exemplos

Baixe o repositório e abra no navegador, com internet:

- `exemplos/vitrine.html`: página completa, com bonecos e demo de etapas.
- `exemplos/vitrine-pecas.html`: cartas, conversa, antes e depois, cofre e rolagem.

## Montar à mão

### 1. Copie os arquivos

De `skill/estilo-mongarde/assets/vitrine/` para o seu projeto: `vitrine.css`, `vitrine.js` e `desfile.js`. Para as demos extras, também `pecas.css` e `pecas.js`.

### 2. Crie a página

Salve como `index.html` ao lado dos arquivos. Este exemplo já funciona:

```html
<!doctype html>
<html lang="pt-BR">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Minha vitrine</title>
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Passion+One:wght@700;900&family=Source+Sans+3:wght@400;600;700&display=swap">
  <link rel="stylesheet" href="vitrine.css">
  <link rel="stylesheet" href="pecas.css">
</head>
<body class="vt" style="--vt-cor: #a9c6ff; --vt-tinta: #0b1638">
  <section class="vt-capa">
    <div class="vt-capa-grade">
      <div><h1>Corte marcado em um minuto.</h1><p class="vt-sub">Converse e veja como funciona.</p></div>
      <div class="vt-demo"><img class="vt-mascote" id="mascote" alt="" hidden><div id="demo"></div></div>
    </div>
  </section>

  <section class="vt-rua" id="turma">
    <h2>A turma.</h2>
    <div class="vt-palco"><canvas aria-hidden="true"></canvas><div class="vt-rotulos"></div></div>
    <div class="vt-guia">
      <button class="vt-seta" type="button" data-guia="antes" aria-label="Anterior">‹</button>
      <div class="vt-guia-texto" aria-live="polite"><b data-guia="nome"></b><span data-guia="texto"></span></div>
      <a class="vt-bt" data-guia="link" hidden>Conhecer</a>
      <button class="vt-seta" type="button" data-guia="depois" aria-label="Próximo">›</button>
    </div>
  </section>

  <script src="desfile.js"></script>
  <script src="vitrine.js"></script>
  <script src="pecas.js"></script>
  <script>
    const turma = [
      { id: 'agenda', nome: 'Agenda', texto: 'Marca e remarca.', cor: '#3f83f0', forma: 'cubo', rosto: 'tela', acessorio: 'antena', link: '#demo' },
      { id: 'caixa', nome: 'Caixa', texto: 'Fecha o dia.', cor: '#e8b931', forma: 'torre', link: '#demo' },
      { id: 'lembrete', nome: 'Lembrete', texto: 'Avisa na véspera.', cor: '#e2455c', forma: 'bola', rosto: 'feliz', acessorio: 'fone', link: '#demo' },
    ];
    MongardeVitrine.rua(document.getElementById('turma'), { itens: turma });

    const mascote = document.getElementById('mascote');
    MongardeDesfile.retrato(turma[0]).then((foto) => { mascote.src = foto; mascote.hidden = false; });

    MongardeVitrine.conversa(document.getElementById('demo'), {
      nome: 'Barbearia de exemplo',
      inicio: ['Oi! Quer marcar um horário?'],
      respostas: [
        { pergunta: 'Tem hora hoje?', chaves: ['hoje', 'hora'], resposta: 'Tenho às 17h e às 18h30.' },
        { pergunta: 'Quanto é o corte?', chaves: ['preço', 'quanto'], resposta: 'R$ 45, com lavagem.' },
      ],
      semResposta: 'Vou chamar alguém da equipe.',
    });
  </script>
</body>
</html>
```

### 3. Troque a cor

`--vt-cor` é o fundo do topo e `--vt-tinta` é o texto sobre ele. Pares prontos:

| Cor | `--vt-cor` | `--vt-tinta` |
|---|---|---|
| Pêssego | `#ffb38a` | `#2a0f04` |
| Azul | `#a9c6ff` | `#0b1638` |
| Limão | `#c9ee55` | `#1a2204` |
| Rosa | `#ffa3bd` | `#35060f` |
| Coral | `#ff7a6b` | `#2e0505` |

Cada seção pode ter a sua: ponha as variáveis nela. `--vt-depois` pinta a borda do topo com a cor da seção seguinte.

### 4. Crie seus bonecos

| Campo | Opções |
|---|---|
| `forma` | `cubo`, `bola`, `gota`, `torre` |
| `rosto` | `olhos`, `feliz`, `pisca`, `tela` (robô) |
| `acessorio` | `antena`, `folha`, `fone`, `bone`, ou nenhum |
| `cor` | qualquer cor em hexadecimal |
| `selo` | etiqueta curta, como `novo` |

### 5. Escolha a demo

![Demos da vitrine](../previews/vitrine-pecas.png)

| Demo | Boa para | Função |
|---|---|---|
| Etapas | treino, produção, checklist | `demo` |
| Cartas | aprovar sugestões, triagem | `cartas` |
| Conversa | atendimento, WhatsApp | `conversa` |
| Antes e depois | design, revisão, reforma | `trocas` |
| Cofre | promoção, sorteio, lançamento | `cofre` |
| Rolagem | mostrar um processo ou vídeo | `rolagem` |

`demo` vem em `vitrine.js`; as outras, em `pecas.js`. As opções estão em [references/vitrine.md](../skill/estilo-mongarde/references/vitrine.md) e o uso real, em `exemplos/vitrine-pecas.html`.

## Se algo der errado

- **Aparecem só os nomes, sem bonecos:** o navegador está sem WebGL, sem internet ou bloqueou o `cdn.jsdelivr.net`. Dá para usar o Three.js instalado no projeto: passe `three: await import('three')` em `rua` e em `retrato`.
- **Bonecos parados:** o aparelho está com "reduzir movimento" ligado. É proposital.
- **Nada aparece:** confira a ordem dos scripts (`desfile.js`, `vitrine.js`, `pecas.js`) e o `class="vt"` no `<body>`.
- **O cofre não protege nada:** a senha fica no código da página. Cupom de verdade se confere no servidor.

Inspirado em [deidegraca.com.br](https://deidegraca.com.br), de Matheus Mongarde. O código e os bonecos são deste pacote: não use os personagens nem os textos do site dele.
