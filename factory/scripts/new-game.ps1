# new-game.ps1 — crée un nouveau jeu en clonant le template Godot (Windows PowerShell).
# Usage : .\factory\scripts\new-game.ps1 -Slug dash-ninja -Display "Dash Ninja"
param(
  [Parameter(Mandatory = $true)][string]$Slug,
  [string]$Display = ""
)

if ([string]::IsNullOrWhiteSpace($Display)) { $Display = $Slug }

$Root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$Template = Join-Path $Root "factory\templates\godot-game"
$Dest = Join-Path $Root "games\$Slug"

if (Test-Path $Dest) {
  Write-Error "ERREUR : $Dest existe déjà."
  exit 1
}

New-Item -ItemType Directory -Force -Path (Join-Path $Root "games") | Out-Null
Copy-Item -Recurse $Template $Dest

# Renomme le projet dans project.godot
$projFile = Join-Path $Dest "project.godot"
if (Test-Path $projFile) {
  (Get-Content $projFile) -replace '^config/name=.*', "config/name=`"$Display`"" |
    Set-Content -Encoding utf8 $projFile
}

Write-Host "OK Jeu cree : games/$Slug  (nom : `"$Display`")"
Write-Host "Prochaines etapes :"
Write-Host "  1. Ouvre games/$Slug dans Godot 4.5 (1re fois -> valide les export presets)"
Write-Host "  2. Donne ton accroche a l'agent concepteur (factory/agents/01-concepteur.md)"
Write-Host "  3. Laisse l'agent codeur generer le jeu (factory/agents/02-codeur-godot.md)"
