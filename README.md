# Estilo Mongarde

Skill para o Claude Code que aplica em qualquer sistema o visual do [ZapFlow OS](https://github.com/matheusmongarde/zapflow).

**O estilo é de [Matheus Mongarde](https://github.com/matheusmongarde).** Este pacote só o organiza como skill. Licença MIT (veja `LICENSE`).

| Claro | Escuro |
|---|---|
| ![Financeiro claro](previews/financeiro.png) | ![Financeiro escuro](previews/financeiro-escuro.png) |
| ![Clientes](previews/clientes.png) | ![Formulário](previews/lancamento.png) |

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

Sem Claude Code: copie `mongarde.css` e `mongarde-vidro.css` de `skill/estilo-mongarde/assets/`, nessa ordem.

## O que vem

- `skill/estilo-mongarde/`: a skill, com CSS, componentes React e telas originais de referência.
- `exemplos/`: `financeiro.html`, `clientes.html` e `lancamento.html`. Abra no navegador; o botão **Tema** alterna claro e escuro. Os dados são fictícios e a fonte vem do Google Fonts.
- `previews/`: imagens dos exemplos.

## Créditos e uso

Mantenha o aviso de licença ao copiar o CSS ou os componentes. Não use o nome nem o logo do ZapFlow no seu produto.
