#!/usr/bin/env bash
# Instala e atualiza a skill estilo-mongarde (Claude Code). macOS e Linux.
#   bash install.sh              instala ou atualiza
#   bash install.sh --check      só avisa se há versão nova (não muda nada)
#   bash install.sh --uninstall  remove a skill
set -euo pipefail

REPO="${MONGARDE_REPO:-https://github.com/xCONEx/estilo-mongarde.git}"
BASE="${MONGARDE_HOME:-$HOME/.estilo-mongarde}"
SKILLS="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills"
DEST="$SKILLS/estilo-mongarde"

main() {
  command -v git >/dev/null || { echo "Instale o git e rode de novo." >&2; exit 1; }
  local modo="${1:-}"

  if [ "$modo" = "--uninstall" ]; then
    rm -rf "$DEST" "$BASE"
    echo "Skill removida."
    return
  fi

  if [ "$modo" = "--check" ]; then
    [ -d "$BASE/.git" ] || { echo "Ainda não instalado pelo install.sh."; return; }
    git -C "$BASE" fetch -q origin main || { echo "Não consegui consultar o git agora."; return; }
    if [ "$(git -C "$BASE" rev-parse HEAD)" = "$(git -C "$BASE" rev-parse origin/main)" ]; then
      echo "Em dia (versão $(cat "$BASE/VERSION"))."
    else
      echo "Há atualização: $(cat "$BASE/VERSION") -> $(git -C "$BASE" show origin/main:VERSION)."
      git -C "$BASE" log --format='  - %s' HEAD..origin/main
      echo "Para atualizar: bash \"$BASE/install.sh\""
    fi
    return
  fi

  local antes=""
  if [ -d "$BASE/.git" ]; then
    antes="$(cat "$BASE/VERSION" 2>/dev/null || true)"
    git -C "$BASE" pull -q --ff-only || { echo "Não consegui atualizar. Há mudanças locais em $BASE?" >&2; exit 1; }
  else
    git clone -q --depth 1 "$REPO" "$BASE"
  fi

  mkdir -p "$SKILLS"
  # Uma cópia que não veio deste instalador é guardada antes de ser trocada.
  if [ -d "$DEST" ] && [ ! -f "$DEST/.instalado-por-script" ]; then
    local copia="$BASE-copia-anterior-$(date +%Y%m%d%H%M%S)"
    mv "$DEST" "$copia"
    echo "A skill que já existia foi guardada em $copia"
  fi
  rm -rf "$DEST"
  cp -R "$BASE/skill/estilo-mongarde" "$DEST"
  touch "$DEST/.instalado-por-script"

  local agora; agora="$(cat "$BASE/VERSION")"
  if [ -n "$antes" ] && [ "$antes" != "$agora" ]; then
    echo "Atualizado: $antes -> $agora"
  else
    echo "Pronto: versão $agora em $DEST"
  fi
  echo "No Claude Code: /estilo-mongarde aplica no meu sistema, mostra o plano antes"
}

main "$@"
