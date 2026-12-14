# Instala e atualiza a skill estilo-mongarde (Claude Code). Windows.
#   .\install.ps1              instala ou atualiza
#   .\install.ps1 -Check       só avisa se há versão nova
#   .\install.ps1 -Uninstall   remove a skill
param([switch]$Check, [switch]$Uninstall)
$ErrorActionPreference = 'Stop'

$repo = if ($env:MONGARDE_REPO) { $env:MONGARDE_REPO } else { 'https://github.com/xCONEx/estilo-mongarde.git' }
$base = Join-Path $HOME '.estilo-mongarde'
$config = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
$skills = Join-Path $config 'skills'
$dest = Join-Path $skills 'estilo-mongarde'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) { throw 'Instale o git e rode de novo.' }

if ($Uninstall) {
  foreach ($p in @($dest, $base)) { if (Test-Path $p) { Remove-Item $p -Recurse -Force } }
  Write-Host 'Skill removida.'; return
}

if ($Check) {
  if (-not (Test-Path (Join-Path $base '.git'))) { Write-Host 'Ainda não instalado pelo instalador.'; return }
  git -C $base fetch -q origin main
  if ((git -C $base rev-parse HEAD) -eq (git -C $base rev-parse origin/main)) { Write-Host 'Em dia.' }
  else { Write-Host 'Há atualização:'; git -C $base log --format='  - %s' HEAD..origin/main; Write-Host "Para atualizar, rode: $base\install.ps1" }
  return
}

if (Test-Path (Join-Path $base '.git')) { git -C $base pull -q --ff-only } else { git clone -q --depth 1 $repo $base }
if ($LASTEXITCODE -ne 0) { throw 'O git falhou. Nada foi alterado na skill.' }

New-Item -ItemType Directory -Force $skills | Out-Null
if ((Test-Path $dest) -and -not (Test-Path (Join-Path $dest '.instalado-por-script'))) {
  $copia = "$base-copia-anterior-$(Get-Date -Format yyyyMMddHHmmss)"
  Move-Item $dest $copia
  Write-Host "A skill que já existia foi guardada em $copia"
}
if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
Copy-Item (Join-Path $base 'skill\estilo-mongarde') $dest -Recurse
New-Item -ItemType File -Force (Join-Path $dest '.instalado-por-script') | Out-Null
Write-Host "Pronto: versão $(Get-Content (Join-Path $base 'VERSION'))"
