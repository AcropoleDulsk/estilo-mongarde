# Estilo Mongarde

Skill para o Claude Code que aplica em qualquer sistema o visual do [ZapFlow OS](https://github.com/matheusmongarde/zapflow).

**O estilo é de [Matheus Mongarde](https://github.com/matheusmongarde).** Este pacote só o organiza como skill. Licença MIT (veja `LICENSE`).

| Claro | Escuro |
|---|---|
| ![Financeiro claro](previews/financeiro.png) | ![Financeiro escuro](previews/financeiro-escuro.png) |
| ![Clientes](previews/clientes.png) | ![Formulário](previews/lancamento.png) |
| ![Menu recolhido](previews/financeiro-recolhido.png) | |
| ![Componentes](previews/componentes.png) | ![Componentes escuro](previews/componentes-escuro.png) |

## Instalar

Baixe esta pasta e, dentro dela, rode:

```bash
mkdir -p ~/.claude/skills && cp -R skill/estilo-mongarde ~/.claude/skills/
```

No Windows, copie `skill/estilo-mongarde` para `%USERPROFILE%\\.claude\\skills\\`.

## Usar

No Claude Code, dentro do seu projeto:

```
/estilo-mongarde aplica no meu sistema, mostra o plano antes
```

Sem Claude Code: copie `styles.css` e `kit.css` de `skill/estilo-mongarde/assets/original/`, nessa ordem.

## O que vem

- `skill/estilo-mongarde/assets/original/`: o CSS completo do sistema (claro e escuro).
- `assets/icones/`: 233 ícones em SVG, `sprite.svg` e `galeria.html` (Lucide, licença ISC).
- `assets/componentes/`: componentes React (indicadores, gráficos, medidores, busca, animações).
- `assets/codigo-telas/`: o código das telas originais, como referência.
- `assets/telas/`: imagens das telas originais.
- Menu lateral que recolhe, gaveta no celular, barra de cima e entrada animada (`assets/casca.js` para quem não usa React).
- `references/`: padrões de composição, mapa de ícones e índice de classes.
- `exemplos/`: financeiro, clientes, formulário e componentes. Abra no navegador; o botão **Tema** alterna claro e escuro. Os dados são fictícios e a fonte vem do Google Fonts.

O logo e o mascote do ZapFlow não fazem parte do pacote.

## Créditos e uso

Mantenha o aviso de licença ao copiar o CSS ou os componentes. Não use o nome nem o logo do ZapFlow no seu produto.
