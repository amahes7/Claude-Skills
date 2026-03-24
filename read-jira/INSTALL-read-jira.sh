#!/bin/bash

# Read Jira Skill Installation Script
# This script helps install the read-jira skill for Claude Code

set -e

echo "========================================="
echo "Read Jira Skill Installation"
echo "========================================="
echo ""

# Detect Claude skills directory
SKILLS_DIR=""
if [ -d "$HOME/.claude/skills" ]; then
    SKILLS_DIR="$HOME/.claude/skills"
elif [ -d ".claude/skills" ]; then
    SKILLS_DIR=".claude/skills"
else
    echo "Claude skills directory not found."
    echo "Where would you like to install the skill?"
    echo "1) Global: $HOME/.claude/skills/"
    echo "2) Project: ./.claude/skills/"
    echo "3) Custom path"
    read -p "Enter choice (1-3): " choice

    case $choice in
        1)
            SKILLS_DIR="$HOME/.claude/skills"
            mkdir -p "$SKILLS_DIR"
            ;;
        2)
            SKILLS_DIR=".claude/skills"
            mkdir -p "$SKILLS_DIR"
            ;;
        3)
            read -p "Enter custom path: " SKILLS_DIR
            mkdir -p "$SKILLS_DIR"
            ;;
        *)
            echo "Invalid choice. Exiting."
            exit 1
            ;;
    esac
fi

echo "Installing to: $SKILLS_DIR"
echo ""

# Copy skill file
if [ -f "read-jira.md" ]; then
    cp read-jira.md "$SKILLS_DIR/"
    echo "✓ Copied read-jira.md"
else
    echo "✗ Error: read-jira.md not found"
    exit 1
fi

echo ""
echo "========================================="
echo "Installation Complete!"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Configure Atlassian MCP server in Claude settings"
echo "2. Set environment variables:"
echo "   - JIRA_URL"
echo "   - JIRA_EMAIL"
echo "   - JIRA_API_TOKEN"
echo "3. Restart Claude Code"
echo "4. Use the skill with: /read-jira"
echo ""
echo "For detailed instructions, see: README-read-jira.md"
