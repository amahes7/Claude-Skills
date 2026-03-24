#!/usr/bin/env bash
#
# Installation script for fix-the-bug skill
# This script installs the fix-the-bug skill for Claude CLI
#

set -e

echo "=================================="
echo "Fix-The-Bug Skill Installer"
echo "=================================="
echo ""

# Define paths
SKILL_NAME="fix-the-bug"
CLAUDE_SKILLS_DIR="$HOME/.claude/skills"
SKILL_TARGET_DIR="$CLAUDE_SKILLS_DIR/$SKILL_NAME"
ARCHIVE_NAME="fix-the-bug-skill.tar.gz"

# Check if Claude CLI is installed
if [ ! -d "$HOME/.claude" ]; then
    echo "❌ Error: Claude CLI directory not found at ~/.claude"
    echo "   Please install Claude CLI first."
    exit 1
fi

# Create skills directory if it doesn't exist
if [ ! -d "$CLAUDE_SKILLS_DIR" ]; then
    echo "📁 Creating skills directory..."
    mkdir -p "$CLAUDE_SKILLS_DIR"
fi

# Check if skill already exists
if [ -d "$SKILL_TARGET_DIR" ]; then
    echo "⚠️  Warning: Skill already exists at $SKILL_TARGET_DIR"
    read -p "   Do you want to overwrite it? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
    echo "🗑️  Removing existing skill..."
    rm -rf "$SKILL_TARGET_DIR"
fi

# Install from archive if it exists
if [ -f "$ARCHIVE_NAME" ]; then
    echo "📦 Extracting skill from archive..."
    mkdir -p "$SKILL_TARGET_DIR"
    tar -xzf "$ARCHIVE_NAME" -C "$CLAUDE_SKILLS_DIR"
    echo "✅ Skill extracted successfully"
else
    echo "❌ Error: Archive file not found: $ARCHIVE_NAME"
    echo "   Please ensure $ARCHIVE_NAME is in the current directory"
    exit 1
fi

# Verify installation
if [ -f "$SKILL_TARGET_DIR/SKILL.md" ]; then
    echo ""
    echo "=================================="
    echo "✅ Installation Successful!"
    echo "=================================="
    echo ""
    echo "The fix-the-bug skill has been installed to:"
    echo "  $SKILL_TARGET_DIR"
    echo ""
    echo "Usage:"
    echo "  /fix-the-bug WTR-12092    # With Jira ID"
    echo "  /fix-the-bug              # Will prompt for ID"
    echo ""
    echo "The skill will:"
    echo "  1. Fetch Jira issue details"
    echo "  2. Identify the repository"
    echo "  3. Systematically debug and fix"
    echo "  4. Create commits with Jira references"
    echo "  5. Prepare Jira updates"
    echo ""
    echo "Requirements:"
    echo "  - Atlassian MCP server configured"
    echo "  - Access to Jira instance"
    echo "  - Git repository"
    echo ""
    echo "Restart your Claude CLI session to use the skill."
    echo ""
else
    echo ""
    echo "=================================="
    echo "❌ Installation Failed"
    echo "=================================="
    echo ""
    echo "SKILL.md not found in $SKILL_TARGET_DIR"
    echo "Please check the archive and try again."
    exit 1
fi
