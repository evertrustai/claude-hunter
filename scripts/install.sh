#!/usr/bin/env bash
set -euo pipefail

# Claude Hunter Installer
# https://github.com/EverTrustAI/claude-hunter

VERSION="1.0.0"
REPO_URL="https://github.com/EverTrustAI/claude-hunter.git"
DEFAULT_TARGET="$HOME/.claude/skills/claude-hunter"

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'
BOLD='\033[1m'

print_banner() {
    echo -e "${CYAN}"
    echo "   ╔═══════════════════════════════════════════╗"
    echo "   ║          CLAUDE HUNTER v${VERSION}            ║"
    echo "   ║   Bug Bounty Skill Arsenal for Claude     ║"
    echo "   ╚═══════════════════════════════════════════╝"
    echo -e "${NC}"
}

print_step() {
    echo -e "${BLUE}[*]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[+]${NC} $1"
}

print_warn() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
    echo -e "${RED}[-]${NC} $1"
}

usage() {
    echo "Usage: install.sh [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  --target DIR     Install to custom directory (default: ~/.claude/skills/claude-hunter)"
    echo "  --category CAT   Install only a specific category (ai, api, web, cloud, etc.)"
    echo "  --update         Update existing installation"
    echo "  --uninstall      Remove Claude Hunter"
    echo "  --list           List available categories"
    echo "  -h, --help       Show this help"
    exit 0
}

list_categories() {
    echo -e "${BOLD}Available Categories:${NC}"
    echo ""
    echo "  ai            AI/LLM Security (27 skills)"
    echo "  api           API Security (37 skills)"
    echo "  web           Web Security (46 skills)"
    echo "  hunt          Vulnerability Hunting (24 skills)"
    echo "  cloud         Cloud Security (13 skills)"
    echo "  auth          Auth & Identity (2 skills)"
    echo "  mobile        Mobile Security (4 skills)"
    echo "  recon         Recon & Discovery (6 skills)"
    echo "  tools         Tool Integration (5 skills)"
    echo "  methodology   Workflow & Strategy (14 skills)"
    echo "  reporting     Reporting & Triage (5 skills)"
    echo "  web3          Web3/Blockchain (2 skills)"
    echo "  specialty     Specialized Hunters (27 skills)"
    echo ""
    echo "  Total: 212 skills across 13 categories"
    exit 0
}

check_deps() {
    if ! command -v git &> /dev/null; then
        print_error "git is required but not installed."
        exit 1
    fi
}

install_full() {
    local target="$1"

    if [ -d "$target" ]; then
        print_warn "Claude Hunter already installed at $target"
        read -p "Overwrite? (y/N): " confirm
        if [[ "$confirm" != [yY] ]]; then
            echo "Aborted."
            exit 0
        fi
        rm -rf "$target"
    fi

    print_step "Cloning Claude Hunter to $target..."
    mkdir -p "$(dirname "$target")"
    git clone --depth 1 "$REPO_URL" "$target" 2>/dev/null

    print_success "Installed $(find "$target/skills" -name "SKILL.md" | wc -l | tr -d ' ') skills"
}

install_category() {
    local target="$1"
    local category="$2"

    print_step "Installing category: $category"
    mkdir -p "$target"

    if [ -d "$target/.git" ]; then
        cd "$target"
        git sparse-checkout set "skills/$category" "commands" "CLAUDE.md"
        git pull origin main 2>/dev/null
    else
        mkdir -p "$(dirname "$target")"
        git clone --depth 1 --filter=blob:none --sparse "$REPO_URL" "$target" 2>/dev/null
        cd "$target"
        git sparse-checkout set "skills/$category" "commands" "CLAUDE.md"
    fi

    local count
    count=$(find "$target/skills/$category" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')
    print_success "Installed $count skills from $category"
}

update_install() {
    local target="$1"

    if [ ! -d "$target/.git" ]; then
        print_error "No Claude Hunter installation found at $target"
        exit 1
    fi

    print_step "Updating Claude Hunter..."
    cd "$target"
    git pull origin main 2>/dev/null

    local count
    count=$(find "$target/skills" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')
    print_success "Updated — $count skills loaded"
}

uninstall() {
    local target="$1"

    if [ ! -d "$target" ]; then
        print_error "No Claude Hunter installation found at $target"
        exit 1
    fi

    print_warn "This will remove Claude Hunter from $target"
    read -p "Continue? (y/N): " confirm
    if [[ "$confirm" != [yY] ]]; then
        echo "Aborted."
        exit 0
    fi

    rm -rf "$target"
    print_success "Claude Hunter uninstalled"
}

# Parse arguments
TARGET="$DEFAULT_TARGET"
CATEGORY=""
ACTION="install"

while [[ $# -gt 0 ]]; do
    case $1 in
        --target) TARGET="$2"; shift 2 ;;
        --category) CATEGORY="$2"; shift 2 ;;
        --update) ACTION="update"; shift ;;
        --uninstall) ACTION="uninstall"; shift ;;
        --list) list_categories ;;
        -h|--help) usage ;;
        *) print_error "Unknown option: $1"; usage ;;
    esac
done

# Run
print_banner
check_deps

case $ACTION in
    install)
        if [ -n "$CATEGORY" ]; then
            install_category "$TARGET" "$CATEGORY"
        else
            install_full "$TARGET"
        fi
        ;;
    update)
        update_install "$TARGET"
        ;;
    uninstall)
        uninstall "$TARGET"
        ;;
esac

echo ""
print_success "Claude Hunter v${VERSION} ready"
echo -e "  ${BOLD}Start hunting:${NC} Open Claude Code and describe your target"
echo -e "  ${BOLD}Quick check:${NC}  /hunter-status"
echo ""
