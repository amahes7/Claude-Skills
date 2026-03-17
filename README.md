# Claude Skills Local

This folder contains all Claude CLI skills for local installation and team sharing.

## 📦 Files Included

### Skills Packages (Ready to Install)
- **add-uts-skill.tar.gz** (10KB) - Unit test generator for branch changes
- **debug-me-skill.tar.gz** (8.4KB) - Systematic debugging skill
- **refactor-pr-skill.tar.gz** (6.7KB) - PR/branch code refactoring skill

### Documentation
- **add-uts-README.md** (8.1KB) - Installation and usage guide for add-uts
- **debug-me-README.md** (6.8KB) - Installation and usage guide for debug-me
- **refactor-pr-README.md** (10KB) - Installation and usage guide for refactor-pr
- **SKILLS-SUMMARY.md** (9.5KB) - Complete collection overview and workflow guide

## 🚀 Quick Installation

```bash
# Install all skills
cd ~/.claude/skills
tar -xzf "/path/to/Claude Skills Local/debug-me-skill.tar.gz"
tar -xzf "/path/to/Claude Skills Local/refactor-pr-skill.tar.gz"
tar -xzf "/path/to/Claude Skills Local/add-uts-skill.tar.gz"

# Verify installation
ls -la ~/.claude/skills/
```

## 📖 Skills Overview

### `/debug-me` - Systematic Debugging
Debug like a senior dev: Root cause → Hypotheses → Fixes → Documentation

**Usage:** `/debug-me <issue or error>`

### `/refactor-pr` - Code Optimization
Fetch and refactor code from PRs or branches for better quality and performance

**Usage:** `/refactor-pr <pr-number|branch-name>`

**Prerequisites:** GitHub CLI (`gh`) authenticated

### `/add-uts` - Unit Test Generator
Generate comprehensive unit tests for branch changes with 80%+ coverage

**Usage:** `/add-uts <branch-name>`

## 📚 Documentation

For complete details, installation instructions, and usage examples, see:
- **SKILLS-SUMMARY.md** - Complete overview and workflow guide
- Individual README files for each skill

## 🔄 Recommended Workflow

```bash
# 1. Implement feature
git checkout -b feature/new-api

# 2. Generate tests
/add-uts feature/new-api

# 3. Debug if needed
/debug-me [any issues]

# 4. Optimize code
/refactor-pr feature/new-api

# 5. Create PR
git push origin feature/new-api
```

## 📤 Sharing with Team

Share this entire folder with your team. Each skill package includes complete documentation.

---

**Last Updated:** 2026-03-17
**Skills Version:** 1.0.0
