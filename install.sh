#!/bin/bash
set -e

# Open Talon Installer
# Installs Claude Code skills to your project or globally

REPO_URL="https://github.com/muammeryldrm42/open-talon.git"
TEMP_DIR=$(mktemp -d)
BOLD="\033[1m"
GREEN="\033[0;32m"
CYAN="\033[0;36m"
YELLOW="\033[0;33m"
NC="\033[0m"

echo -e "${BOLD}${CYAN}"
echo "  ___                    _____     _             "
echo " / _ \ _ __   ___ _ __  |_   _|_ _| | ___  _ __  "
echo "| | | | '_ \ / _ \ '_ \   | |/ _\` | |/ _ \| '_ \ "
echo "| |_| | |_) |  __/ | | |  | | (_| | | (_) | | | |"
echo " \___/| .__/ \___|_| |_|  |_|\__,_|_|\___/|_| |_|"
echo "      |_|                                          "
echo -e "${NC}"
echo -e "${BOLD}The ultimate collection of Claude Code skills${NC}"
echo ""

cleanup() {
    rm -rf "$TEMP_DIR"
}
trap cleanup EXIT

# Parse arguments
INSTALL_MODE="local"
while [[ $# -gt 0 ]]; do
    case $1 in
        --global|-g)
            INSTALL_MODE="global"
            shift
            ;;
        --help|-h)
            echo "Usage: install.sh [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  --global, -g    Install skills globally (~/.claude/commands/)"
            echo "  --help, -h      Show this help message"
            echo ""
            echo "By default, skills are installed to ./.claude/commands/ in the current directory."
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

if [ "$INSTALL_MODE" = "global" ]; then
    TARGET_DIR="$HOME/.claude/commands"
    echo -e "${YELLOW}Installing globally to ${TARGET_DIR}${NC}"
else
    TARGET_DIR="./.claude/commands"
    echo -e "${YELLOW}Installing locally to ${TARGET_DIR}${NC}"
fi

echo ""
echo "Downloading Open Talon skills..."
git clone --depth 1 --quiet "$REPO_URL" "$TEMP_DIR/open-talon"

mkdir -p "$TARGET_DIR"

# Count skills
SKILL_COUNT=$(find "$TEMP_DIR/open-talon/.claude/commands" -name "*.md" 2>/dev/null | wc -l)

# Copy skills
cp -r "$TEMP_DIR/open-talon/.claude/commands/"*.md "$TARGET_DIR/"

echo ""
echo -e "${GREEN}${BOLD}Successfully installed ${SKILL_COUNT} skills!${NC}"
echo ""
echo "Available skills:"
echo ""

for skill_file in "$TARGET_DIR"/*.md; do
    skill_name=$(basename "$skill_file" .md)
    echo -e "  ${CYAN}/${skill_name}${NC}"
done

echo ""
echo -e "Use any skill in Claude Code by typing ${BOLD}/<skill-name>${NC}"
echo -e "Example: ${CYAN}/review src/main.ts${NC}"
echo ""
echo -e "${GREEN}Happy coding with Open Talon!${NC}"
