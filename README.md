# Estilo Mongarde

Skill para Claude Code, Codex e outras IAs que aplica em qualquer sistema o visual do [ZapFlow OS](https://github.com/matheusmongarde/zapflow).

**O estilo é de [Matheus Mongarde](https://github.com/matheusmongarde).** Este pacote só o organiza como skill. Licença MIT (veja `LICENSE`).

| Claro | Escuro |
|---|---|
| ![Financeiro claro](previews/financeiro.png) | ![Financeiro escuro](previews/financeiro-escuro.png) |
| ![Clientes](previews/clientes.png) | ![Formulário](previews/lancamento.png) |
| ![Menu recolhido](previews/financeiro-recolhido.png) | |
| ![Componentes](previews/componentes.png) | ![Componentes escuro](previews/componentes-escuro.png) |

## Instalar

macOS e Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/xCONEx/estilo-mongarde/main/install.sh | bash
```

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/xCONEx/estilo-mongarde/main/install.ps1 | iex
```

O instalador coloca a skill em dois lugares:

| Pasta | Quem lê |
|---|---|
| `~/.claude/skills/estilo-mongarde` | Claude Code |
| `~/.agents/skills/estilo-mongarde` | Codex e outras ferramentas que seguem o padrão [Agent Skills](https://agentskills.io) |

É preciso ter o `git`. Se preferir ler antes de rodar, baixe o arquivo e abra.

## Atualizar

Rode o mesmo comando de instalação. Para só consultar se há versão nova:

```bash
bash ~/.estilo-mongarde/install.sh --check
```

A skill também consulta ao ser usada e avisa. Ela não atualiza sozinha. Novidades em [CHANGELOG.md](CHANGELOG.md).

## Usar

No Claude Code, dentro do seu projeto:

```
/estilo-mongarde aplica no meu sistema, mostra o plano antes
```

No Codex (ou digite `/skills` para ver a lista):

```
$estilo-mongarde aplica no meu sistema, mostra o plano antes
```

Em outra IA que não carrega skills sozinha, peça:

```
Leia ~/.agents/skills/estilo-mongarde/SKILL.md e aplique esse estilo no meu sistema, mostra o plano antes
```

Para deixar fixo em um projeto, ponha essa frase no `AGENTS.md` dele.

Sem IA: copie `styles.css` e `kit.css` de `skill/estilo-mongarde/assets/original/`, nessa ordem.

## Versões

![Versão energia](previews/academia.png)

`energia`, `oceano` e `floresta` mudam cor e fundo por cima do original. São acréscimos deste pacote, não do design do Mongarde.

## Vitrine: landing page com bonecos 3D

![Modo vitrine](previews/vitrine.png)
![Desfile de bonecos](previews/vitrine-bonecos.png)

Topo em cor chapada, demo jogável e uma turma de bonecos de pelúcia que andam, acenam e seguem o mouse. Peça `/estilo-mongarde faz uma landing no modo vitrine` ou abra `exemplos/vitrine.html`.

Inspirado em [deidegraca.com.br](https://deidegraca.com.br), de Matheus Mongarde. O código e os bonecos são deste pacote; os personagens do site dele não estão incluídos. Usa [Three.js](https://threejs.org) (MIT), carregado do jsDelivr.

## O que vem

- `skill/estilo-mongarde/assets/original/`: o CSS completo do sistema (claro e escuro).
- `assets/icones/`: 233 ícones em SVG, `sprite.svg` e `galeria.html` (Lucide, licença ISC).
- `assets/componentes/`: componentes React (indicadores, gráficos, medidores, busca, animações).
- `assets/codigo-telas/`: o código das telas originais, como referência.
- `assets/telas/`: imagens das telas originais.
- Menu lateral que recolhe, gaveta no celular, barra de cima e entrada animada (`assets/casca.js` para quem não usa React).
- `assets/vitrine/`: modo vitrine (CSS, comportamento e motor dos bonecos).
- `references/`: padrões de composição, modo vitrine, mapa de ícones e índice de classes.
- `exemplos/`: financeiro, clientes, formulário, componentes, academia e vitrine. Abra no navegador; o botão **Tema** alterna claro e escuro. Os dados são fictícios e a fonte vem do Google Fonts.

O logo e o mascote do ZapFlow não fazem parte do pacote.

## Créditos e uso

Mantenha o aviso de licença ao copiar o CSS ou os componentes. Não use o nome nem o logo do ZapFlow no seu produto.
