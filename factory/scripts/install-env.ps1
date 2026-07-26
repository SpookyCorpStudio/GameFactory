# install-env.ps1 — Reconstruit l'environnement de l'usine (Godot + templates + butler + godot-mcp).
# Usage : powershell -ExecutionPolicy Bypass -File factory\scripts\install-env.ps1
# Idempotent : relançable. Prérequis : git, node/npm. Tout va dans <repo>/tools (gitignoré).

$ErrorActionPreference = "Stop"
$Version = "4.5.2-stable"
$VerFolder = "4.5.2.stable"
$Root  = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$Tools = Join-Path $Root "tools"
New-Item -ItemType Directory -Force $Tools | Out-Null
Write-Host "== Repo : $Root  | Outils : $Tools =="

# --- 1) Godot éditeur ---
if (-not (Test-Path "$Tools\godot_console.exe")) {
  Write-Host "Telechargement Godot $Version..."
  $zip = "$Tools\godot.zip"
  Invoke-WebRequest -Uri "https://github.com/godotengine/godot/releases/download/$Version/Godot_v${Version}_win64.exe.zip" -OutFile $zip
  Expand-Archive -Force $zip $Tools
  Copy-Item "$Tools\Godot_v${Version}_win64.exe" "$Tools\godot.exe" -Force
  Copy-Item "$Tools\Godot_v${Version}_win64_console.exe" "$Tools\godot_console.exe" -Force
  Remove-Item "$Tools\Godot_v${Version}_win64.exe","$Tools\Godot_v${Version}_win64_console.exe",$zip -Force
  Write-Host ("Godot : " + (& "$Tools\godot_console.exe" --version))
} else { Write-Host "Godot deja present." }

# --- 2) Export templates ---
$dest = "$env:APPDATA\Godot\export_templates\$VerFolder"
if (-not (Test-Path "$dest\version.txt")) {
  Write-Host "Telechargement export templates (~1,3 Go)..."
  $tpz = "$Tools\et.zip"
  Invoke-WebRequest -Uri "https://github.com/godotengine/godot/releases/download/$Version/Godot_v${Version}_export_templates.tpz" -OutFile $tpz
  $tmp = "$Tools\et_tmp"; if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
  Expand-Archive -Force $tpz $tmp
  New-Item -ItemType Directory -Force $dest | Out-Null
  Copy-Item "$tmp\templates\*" $dest -Recurse -Force
  Remove-Item $tpz,$tmp -Recurse -Force
  Write-Host "Export templates installes : $dest"
} else { Write-Host "Export templates deja presents." }

# --- 3) butler (itch.io) ---
if (-not (Test-Path "$Tools\butler\butler.exe")) {
  Write-Host "Telechargement butler..."
  $bz = "$Tools\butler.zip"
  Invoke-WebRequest -Uri "https://broth.itch.zone/butler/windows-amd64/LATEST/archive/default" -OutFile $bz
  New-Item -ItemType Directory -Force "$Tools\butler" | Out-Null
  Expand-Archive -Force $bz "$Tools\butler"
  Remove-Item $bz -Force
  Write-Host ("butler : " + (& "$Tools\butler\butler.exe" version))
} else { Write-Host "butler deja present." }

# --- 4) godot-mcp ---
if (-not (Test-Path "$Tools\godot-mcp\build\index.js")) {
  Write-Host "Clone + build godot-mcp..."
  git clone --depth 1 https://github.com/tugcantopaloglu/godot-mcp.git "$Tools\godot-mcp"
  Push-Location "$Tools\godot-mcp"
  npm install --no-audit --no-fund
  Pop-Location
  Write-Host "godot-mcp pret."
} else { Write-Host "godot-mcp deja present." }

Write-Host "`nOK Environnement pret. Voir ENVIRONMENT.md pour les etapes manuelles (comptes/UEFN)."
