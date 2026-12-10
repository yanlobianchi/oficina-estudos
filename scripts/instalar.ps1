# Instala a skill oficina-estudo no Claude Code (Windows / PowerShell).
# Clona (ou atualiza) o repositório em $HOME\oficina-estudos e cria um link (junction) da skill em $HOME\.claude\skills.
# Registra um hook SessionStart que dá git pull no repo a cada sessão do Claude Code.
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
New-Item -ItemType Junction -Path $destino -Target $origem | Out-Null

$settings = Join-Path $HOME '.claude\settings.json'
$d = if (Test-Path $settings) { Get-Content $settings -Raw | ConvertFrom-Json } else { [pscustomobject]@{} }
if (-not $d.hooks) { $d | Add-Member hooks ([pscustomobject]@{}) -Force }
$starts = @($d.hooks.SessionStart | Where-Object { $_ -and -not ($_.hooks.command -match 'oficina-estudos.*pull') })
$cmd = "git -C `"$repo`" pull --rebase --autostash -q || exit 0"
$starts += [pscustomobject]@{ matcher = 'startup'; hooks = @([pscustomobject]@{ type = 'command'; command = $cmd; timeout = 30 }) }
$d.hooks | Add-Member SessionStart $starts -Force
$d | ConvertTo-Json -Depth 20 | Set-Content $settings -Encoding UTF8

[Environment]::SetEnvironmentVariable('OFICINA_ESTUDO_DIR', $repo, 'User')
Write-Host "Skill linkada: $destino -> $origem (hook de git pull registrado)"
Write-Host "OFICINA_ESTUDO_DIR = $repo (vale para terminais abertos a partir de agora)"
