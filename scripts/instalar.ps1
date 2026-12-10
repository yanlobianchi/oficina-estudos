# Instala a skill oficina-estudo no Claude Code (Windows / PowerShell).
# Clona (ou atualiza) o repositório em $HOME\oficina-estudos e copia a skill para $HOME\.claude\skills.
# Uso: powershell -ExecutionPolicy Bypass -File scripts\instalar.ps1
#  ou, sem clone prévio:
#  git clone https://github.com/yanlobianchi/oficina-estudos "$HOME\oficina-estudos"; & "$HOME\oficina-estudos\scripts\instalar.ps1"
$ErrorActionPreference = 'Stop'

$repo = Join-Path $HOME 'oficina-estudos'
if (Test-Path (Join-Path $repo '.git')) {
    git -C $repo pull --rebase --autostash -q
} elseif (-not (Test-Path $repo)) {
    git clone https://github.com/yanlobianchi/oficina-estudos $repo
}

$origem = Join-Path $repo '.claude\skills\oficina-estudo'
$destino = Join-Path $HOME '.claude\skills\oficina-estudo'
New-Item -ItemType Directory -Force -Path (Split-Path $destino) | Out-Null
if (Test-Path $destino) { Remove-Item -Recurse -Force $destino }
Copy-Item -Recurse $origem $destino

[Environment]::SetEnvironmentVariable('OFICINA_ESTUDO_DIR', $repo, 'User')
Write-Host "Skill instalada em $destino"
Write-Host "OFICINA_ESTUDO_DIR = $repo (vale para terminais abertos a partir de agora)"
