#!/bin/bash

# Local setup script for development
# This script sets up the hook in the current repository

set -e

# Color codes
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🔧 Setting up gitleaks pre-commit hook locally...${NC}"

# Get git directory
GIT_DIR=$(git rev-parse --git-dir)
HOOKS_DIR="$GIT_DIR/hooks"

# Create hooks directory if needed
mkdir -p "$HOOKS_DIR"

# Copy our hook
cp hooks/pre-commit "$HOOKS_DIR/pre-commit"
chmod +x "$HOOKS_DIR/pre-commit"

# Enable the hook
git config hooks.gitleaks.enabled true

echo -e "${GREEN}✅ Local setup completed!${NC}"
echo "Test with: echo 'API_KEY=sk-test123' > test.txt && git add test.txt && git commit -m 'test'"
