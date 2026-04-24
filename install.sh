#!/usr/bin/env bash
# =============================================================================
# oh-my-hermes Installer
# =============================================================================
# One-command setup for the ultimate Hermes Agent plugin framework.
# Makes Hermes ridiculously powerful.
# =============================================================================

set -euo pipefail

# Colors for premium feel
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${PURPLE}"
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                                                              ║"
echo "║                    🌀  OH-MY-HERMES                          ║"
echo "║                                                              ║"
echo "║      The definitive plugin framework for Hermes Agent       ║"
echo "║                                                              ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

echo -e "${CYAN}→ Initializing the ultimate Hermes experience...${NC}\n"

# Configuration
HERMES_CONFIG_DIR="${HOME}/.config/hermes"
SKILLS_DIR="${HERMES_CONFIG_DIR}/skills"
PROFILES_DIR="${HERMES_CONFIG_DIR}/profiles"

# Smart source detection for both one-command (curl) and local dev
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
if [ -f "${SCRIPT_DIR}/README.md" ] && grep -q "oh-my-hermes" "${SCRIPT_DIR}/README.md" 2>/dev/null; then
    OH_MY_HERMES_DIR="${SCRIPT_DIR}"
    echo -e "${GREEN}✓ Running from project source. Using ${OH_MY_HERMES_DIR} directly.${NC}"
    IS_SOURCE_INSTALL=true
else
    OH_MY_HERMES_DIR="${HOME}/.oh-my-hermes"
    REPO_URL="https://github.com/tconley/oh-my-hermes.git"
    IS_SOURCE_INSTALL=false
fi

# Prerequisites
command -v git >/dev/null 2>&1 || { echo -e "${RED}✗ Git is required but not installed.${NC}"; exit 1; }
command -v curl >/dev/null 2>&1 || { echo -e "${RED}✗ curl is required but not installed.${NC}"; exit 1; }

echo -e "${GREEN}✓ Prerequisites satisfied${NC}"

# Clone or update oh-my-hermes (skip if using source)
if [ "$IS_SOURCE_INSTALL" = true ]; then
    echo -e "${CYAN}→ Using local development copy at ${OH_MY_HERMES_DIR}${NC}"
elif [ -d "$OH_MY_HERMES_DIR" ]; then
    echo -e "${YELLOW}→ Updating existing installation...${NC}"
    cd "$OH_MY_HERMES_DIR"
    git pull --quiet || echo -e "${YELLOW}⚠ Could not update repository${NC}"
else
    echo -e "${CYAN}→ Cloning oh-my-hermes into ${OH_MY_HERMES_DIR}...${NC}"
    git clone --depth 1 "$REPO_URL" "$OH_MY_HERMES_DIR" --quiet
    echo -e "${GREEN}✓ Repository cloned successfully${NC}"
fi

# Setup Hermes directories
echo -e "${CYAN}→ Setting up Hermes configuration directories...${NC}"
mkdir -p "$SKILLS_DIR" "$PROFILES_DIR" "$HERMES_CONFIG_DIR/tools"

# Install core skills (create symlinks for easy updates)
echo -e "${CYAN}→ Installing elite skills...${NC}"
for skill in "$OH_MY_HERMES_DIR/skills"/*; do
    if [ -d "$skill" ]; then
        skill_name=$(basename "$skill")
        ln -sfn "$skill" "$SKILLS_DIR/$skill_name"
        echo -e "   ${GREEN}✓${NC} Installed skill: ${CYAN}$skill_name${NC}"
    fi
done

# Install profiles
echo -e "${CYAN}→ Installing premium profiles...${NC}"
for profile in "$OH_MY_HERMES_DIR/profiles"/*; do
    if [ -f "$profile" ]; then
        profile_name=$(basename "$profile")
        cp "$profile" "$PROFILES_DIR/"
        echo -e "   ${GREEN}✓${NC} Installed profile: ${CYAN}$profile_name${NC}"
    fi
done

# Create default config if none exists
if [ ! -f "${HERMES_CONFIG_DIR}/config.json" ]; then
    cat > "${HERMES_CONFIG_DIR}/config.json" << EOF
{
  "profile": "ultimate-coder",
  "skills": ["hermes-coder", "multi-agent-orchestrator", "hermes-reviewer"],
  "enableMemory": true,
  "mcpServers": ["file-editor", "github"],
  "ohMyHermes": {
    "version": "0.1.0",
    "autoUpdate": true,
    "installedAt": "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  }
}
EOF
    echo -e "${GREEN}✓ Created Hermes configuration${NC}"
fi

# Create example skills if directory is empty (foundation)
if [ ! -d "$OH_MY_HERMES_DIR/skills/hermes-coder" ]; then
    echo -e "${YELLOW}→ Creating foundation skills (this is a starter setup)...${NC}"
    mkdir -p "$OH_MY_HERMES_DIR/skills/hermes-coder"
    cat > "$OH_MY_HERMES_DIR/skills/hermes-coder/SKILL.md" << 'EOL'
# hermes-coder

**Advanced coding mastery skill for Hermes Agent**

## Capabilities
- Architecture-first development
- Test-Driven Development (TDD) with rigorous verification
- Systematic debugging with root cause analysis
- Production-grade code generation

## Usage
When activated, Hermes will:
1. Always create a detailed implementation plan
2. Write tests before implementation
3. Use subagents for complex tasks
4. Validate against best practices

**Status**: ✅ Ready for use
EOL
    echo -e "   ${GREEN}✓${NC} Created example: hermes-coder"
fi

# Ensure env dir exists (for both source and installed modes)
mkdir -p "${HOME}/.oh-my-hermes"

# Setup completion and aliases (for CLI integration)
cat > "${HOME}/.oh-my-hermes/env.sh" << EOF
# oh-my-hermes environment
export OH_MY_HERMES_DIR="${OH_MY_HERMES_DIR}"
export HERMES_SKILLS_PATH="${HERMES_CONFIG_DIR}/skills"
export HERMES_PROFILES_PATH="${HERMES_CONFIG_DIR}/profiles"

alias hermes-update="cd \\\$OH_MY_HERMES_DIR && git pull && echo 'oh-my-hermes updated ✨'"
alias ohmy="cd \\\$OH_MY_HERMES_DIR"

echo -e "\\033[0;35m🌀 oh-my-hermes is active (from ${OH_MY_HERMES_DIR}). Use 'hermes profile use ultimate-coder' to begin.\\033[0m"
EOF

# Add sourcing to shell rc files
if [ -f "${HOME}/.bashrc" ]; then
    if ! grep -q "oh-my-hermes" "${HOME}/.bashrc"; then
        echo '[[ -f ~/.oh-my-hermes/env.sh ]] && source ~/.oh-my-hermes/env.sh' >> "${HOME}/.bashrc"
    fi
fi

if [ -f "${HOME}/.zshrc" ]; then
    if ! grep -q "oh-my-hermes" "${HOME}/.zshrc"; then
        echo '[[ -f ~/.oh-my-hermes/env.sh ]] && source ~/.oh-my-hermes/env.sh' >> "${HOME}/.zshrc"
    fi
fi

echo -e "\n${GREEN}══════════════════════════════════════════════════════════════${NC}"
echo -e "${PURPLE}🎉 oh-my-hermes has been successfully installed!${NC}"
echo -e "${GREEN}══════════════════════════════════════════════════════════════${NC}\n"

echo -e "Next steps:"
echo -e "  ${CYAN}1.${NC} Restart your terminal or run: ${YELLOW}source ~/.oh-my-hermes/env.sh${NC}"
echo -e "  ${CYAN}2.${NC} Launch Hermes Agent"
echo -e "  ${CYAN}3.${NC} Run: ${YELLOW}hermes profile use ultimate-coder${NC}"
echo -e "  ${CYAN}4.${NC} Start building something amazing${NC}\n"

echo -e "${BLUE}📖 Explore the skills in ~/.oh-my-hermes/skills${NC}"
echo -e "${BLUE}🔧 Your Hermes config is at ~/.config/hermes/${NC}"
echo -e "\n${PURPLE}Made with passion for the future of autonomous development.${NC}"
echo -e "${CYAN}https://github.com/tconley/oh-my-hermes${NC}\n"
