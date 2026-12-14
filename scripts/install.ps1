# Claude Hunter Installer for Windows
# https://github.com/EverTrustAI/claude-hunter

$Version = "1.0.0"
$RepoUrl = "https://github.com/EverTrustAI/claude-hunter.git"
$DefaultTarget = Join-Path $env:USERPROFILE ".claude\skills\claude-hunter"

function Write-Banner {
    Write-Host ""
    Write-Host "   +=============================================+" -ForegroundColor Cyan
    Write-Host "   |          CLAUDE HUNTER v$Version              |" -ForegroundColor Cyan
    Write-Host "   |   Bug Bounty Skill Arsenal for Claude       |" -ForegroundColor Cyan
    Write-Host "   +=============================================+" -ForegroundColor Cyan
    Write-Host ""
}

function Write-Step { param($msg) Write-Host "[*] $msg" -ForegroundColor Blue }
function Write-Ok { param($msg) Write-Host "[+] $msg" -ForegroundColor Green }
function Write-Warn { param($msg) Write-Host "[!] $msg" -ForegroundColor Yellow }
function Write-Err { param($msg) Write-Host "[-] $msg" -ForegroundColor Red }

param(
    [string]$Target = $DefaultTarget,
    [string]$Category = "",
    [switch]$Update,
    [switch]$Uninstall,
    [switch]$List,
    [switch]$Help
)

if ($Help) {
    Write-Host "Usage: install.ps1 [-Target DIR] [-Category CAT] [-Update] [-Uninstall] [-List]"
    Write-Host ""
    Write-Host "  -Target DIR     Install to custom directory"
    Write-Host "  -Category CAT   Install only a specific category"
    Write-Host "  -Update         Update existing installation"
    Write-Host "  -Uninstall      Remove Claude Hunter"
    Write-Host "  -List           List available categories"
    exit 0
}

if ($List) {
    Write-Host "Available Categories:" -ForegroundColor White
    Write-Host ""
    Write-Host "  ai            AI/LLM Security (27 skills)"
    Write-Host "  api           API Security (37 skills)"
    Write-Host "  web           Web Security (46 skills)"
    Write-Host "  hunt          Vulnerability Hunting (24 skills)"
    Write-Host "  cloud         Cloud Security (13 skills)"
    Write-Host "  auth          Auth & Identity (2 skills)"
    Write-Host "  mobile        Mobile Security (4 skills)"
    Write-Host "  recon         Recon & Discovery (6 skills)"
    Write-Host "  tools         Tool Integration (5 skills)"
    Write-Host "  methodology   Workflow & Strategy (14 skills)"
    Write-Host "  reporting     Reporting & Triage (5 skills)"
    Write-Host "  web3          Web3/Blockchain (2 skills)"
    Write-Host "  specialty     Specialized Hunters (27 skills)"
    Write-Host ""
    Write-Host "  Total: 212 skills across 13 categories"
    exit 0
}

# Check git
try { git --version | Out-Null } catch {
    Write-Err "git is required but not installed."
    exit 1
}

Write-Banner

if ($Uninstall) {
    if (-not (Test-Path $Target)) {
        Write-Err "No Claude Hunter installation found at $Target"
        exit 1
    }
    Write-Warn "This will remove Claude Hunter from $Target"
    $confirm = Read-Host "Continue? (y/N)"
    if ($confirm -ne 'y' -and $confirm -ne 'Y') { Write-Host "Aborted."; exit 0 }
    Remove-Item -Recurse -Force $Target
    Write-Ok "Claude Hunter uninstalled"
    exit 0
}

if ($Update) {
    if (-not (Test-Path (Join-Path $Target ".git"))) {
        Write-Err "No Claude Hunter installation found at $Target"
        exit 1
    }
    Write-Step "Updating Claude Hunter..."
    Push-Location $Target
    git pull origin main 2>$null
    Pop-Location
    $count = (Get-ChildItem -Path "$Target\skills" -Recurse -Filter "SKILL.md").Count
    Write-Ok "Updated - $count skills loaded"
    exit 0
}

# Install
if (Test-Path $Target) {
    Write-Warn "Claude Hunter already installed at $Target"
    $confirm = Read-Host "Overwrite? (y/N)"
    if ($confirm -ne 'y' -and $confirm -ne 'Y') { Write-Host "Aborted."; exit 0 }
    Remove-Item -Recurse -Force $Target
}

$parentDir = Split-Path $Target -Parent
if (-not (Test-Path $parentDir)) {
    New-Item -ItemType Directory -Force -Path $parentDir | Out-Null
}

if ($Category) {
    Write-Step "Installing category: $Category"
    git clone --depth 1 --filter=blob:none --sparse $RepoUrl $Target 2>$null
    Push-Location $Target
    git sparse-checkout set "skills/$Category" "commands" "CLAUDE.md"
    Pop-Location
    $count = (Get-ChildItem -Path "$Target\skills\$Category" -Recurse -Filter "SKILL.md" -ErrorAction SilentlyContinue).Count
    Write-Ok "Installed $count skills from $Category"
} else {
    Write-Step "Cloning Claude Hunter to $Target..."
    git clone --depth 1 $RepoUrl $Target 2>$null
    $count = (Get-ChildItem -Path "$Target\skills" -Recurse -Filter "SKILL.md").Count
    Write-Ok "Installed $count skills"
}

Write-Host ""
Write-Ok "Claude Hunter v$Version ready"
Write-Host "  Start hunting: Open Claude Code and describe your target" -ForegroundColor White
Write-Host "  Quick check:   /hunter-status" -ForegroundColor White
Write-Host ""
