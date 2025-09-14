#!/bin/bash

# Gitleaks Pre-commit Hook Installer
# Installation via: curl -sSL https://raw.githubusercontent.com/your-repo/install.sh | bash

set -e

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Configuration
REPO_URL="https://raw.githubusercontent.com/your-username/gitleaks-precommit-hook/main"
HOOK_URL="$REPO_URL/hooks/pre-commit"

echo -e "${BLUE}🚀 Gitleaks Pre-commit Hook Installer${NC}"
echo "======================================"

# Check if we're in a git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo -e "${RED}❌ Error: Not in a git repository${NC}"
    echo "Please run this from the root of your git project"
    exit 1
fi

GIT_DIR=$(git rev-parse --git-dir)
HOOKS_DIR="$GIT_DIR/hooks"

echo -e "${BLUE}📁 Git hooks directory: $HOOKS_DIR${NC}"

# Create hooks directory if it doesn't exist
mkdir -p "$HOOKS_DIR"

# Backup existing pre-commit hook if it exists
if [[ -f "$HOOKS_DIR/pre-commit" ]]; then
    echo -e "${YELLOW}⚠️  Existing pre-commit hook found. Creating backup...${NC}"
    cp "$HOOKS_DIR/pre-commit" "$HOOKS_DIR/pre-commit.backup.$(date +%Y%m%d_%H%M%S)"
    echo -e "${GREEN}✅ Backup created${NC}"
fi

# Download and install the hook
echo -e "${BLUE}📥 Downloading pre-commit hook...${NC}"
if curl -sSL "$HOOK_URL" -o "$HOOKS_DIR/pre-commit"; then
    chmod +x "$HOOKS_DIR/pre-commit"
    echo -e "${GREEN}✅ Pre-commit hook installed successfully!${NC}"
else
    echo -e "${RED}❌ Failed to download hook from $HOOK_URL${NC}"
    echo "Manual installation instructions:"
    echo "1. Copy hooks/pre-commit to $HOOKS_DIR/pre-commit"
    echo "2. chmod +x $HOOKS_DIR/pre-commit"
    exit 1
fi

# Configure git settings
echo -e "${BLUE}⚙️  Configuring git settings...${NC}"
git config hooks.gitleaks.enabled true
echo -e "${GREEN}✅ Gitleaks hook enabled${NC}"

# Test installation
echo -e "${BLUE}🧪 Testing installation...${NC}"
if [[ -x "$HOOKS_DIR/pre-commit" ]]; then
    echo -e "${GREEN}✅ Hook is executable${NC}"
else
    echo -e "${RED}❌ Hook is not executable${NC}"
    chmod +x "$HOOKS_DIR/pre-commit"
fi

echo ""
echo -e "${GREEN}🎉 Installation completed successfully!${NC}"
echo ""
echo -e "${BLUE}Usage:${NC}"
echo "• The hook will automatically run before each commit"
echo "• To disable: git config hooks.gitleaks.enabled false"
echo "• To enable:  git config hooks.gitleaks.enabled true"
echo "• To skip once: git commit --no-verify"
echo ""
echo -e "${BLUE}Testing:${NC}"
echo "Create a test file with a secret to verify the hook works:"
echo "echo 'API_KEY=sk-1234567890abcdef' > test-secret.txt"
echo "git add test-secret.txt"
echo "git commit -m 'test secret detection'"
echo ""
