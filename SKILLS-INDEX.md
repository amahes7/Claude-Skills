# Claude Skills Local - Index

A collection of custom Claude CLI skills for enhanced productivity and development workflows.

**Last Updated**: 2026-03-24

## Available Skills

### 1. fix-the-bug ⭐ NEW

**Version**: 1.0.0 | **Category**: Debugging, Jira Integration

Comprehensive debugging skill that fetches Jira issues, identifies repositories, and systematically fixes bugs using senior developer methodology.

**Features**:
- 🎫 Fetches Jira issues automatically
- 🔍 Smart repository identification
- 🛠️ 6-phase systematic debugging
- 📝 Jira-referenced commits and branches
- ✅ Complete testing workflow
- 🔄 Jira update preparation

**Usage**: `/fix-the-bug [JIRA-ID]`

**Files**:
- `fix-the-bug-skill.tar.gz` (9.3 KB)
- `INSTALL-fix-the-bug.sh` (2.7 KB)
- `README-fix-the-bug.md` (8.2 KB)
- `QUICKSTART-fix-the-bug.md` (5.0 KB)
- `fix-the-bug.export.json` (5.5 KB)

**Requirements**:
- Claude CLI with skills support
- Atlassian MCP Server
- Git repository
- Jira access

**Install**:
```bash
./INSTALL-fix-the-bug.sh
```

---

### 2. read-jira

**Version**: 1.0.0 | **Category**: Jira Integration

Simple skill to fetch and display Jira issue details.

**Features**:
- Prompts for Jira issue ID
- Fetches complete issue details
- Displays key information (title, description, status, priority, assignee)

**Usage**: `/read-jira`

**Files**:
- `read-jira-skill.tar.gz` (2.9 KB)
- `INSTALL-read-jira.sh` (~1.8 KB)
- `README-read-jira.md` (5.0 KB)
- `QUICKSTART-read-jira.md` (1.4 KB)
- `read-jira.export.json` (3.9 KB)

**Requirements**:
- Claude CLI with skills support
- Atlassian MCP Server
- Jira access

**Install**:
```bash
./INSTALL-read-jira.sh
```

---

### 3. debug-me

**Version**: 1.0.0 | **Category**: Debugging

Systematic debugging skill using senior developer methodology without Jira integration.

**Features**:
- 6-phase debugging process
- Root cause analysis
- Hypothesis testing
- Test generation
- Documentation

**Usage**: `/debug-me [issue description]`

**Files**:
- `debug-me-skill.tar.gz` (8.4 KB)
- `debug-me-README.md` (6.8 KB)

**Requirements**:
- Claude CLI with skills support
- Git repository

---

### 4. refactor-pr

**Version**: 1.0.0 | **Category**: Code Quality

Fetch code from GitHub PR or branch and refactor/optimize for better quality and performance.

**Features**:
- Fetches PR code
- Identifies improvement opportunities
- Refactors systematically
- Maintains functionality

**Usage**: `/refactor-pr [PR-URL or branch]`

**Files**:
- `refactor-pr-skill.tar.gz` (6.7 KB)
- `refactor-pr-README.md` (10 KB)

**Requirements**:
- Claude CLI with skills support
- Git repository
- GitHub access (optional)

---

### 5. add-uts

**Version**: 1.0.0 | **Category**: Testing

Generate comprehensive unit tests for code changes in a branch.

**Features**:
- Analyzes code changes
- Generates unit tests
- Covers edge cases
- Follows testing best practices

**Usage**: `/add-uts [branch-name]`

**Files**:
- `add-uts-skill.tar.gz` (10 KB)
- `add-uts-README.md` (8.1 KB)

**Requirements**:
- Claude CLI with skills support
- Git repository
- Testing framework setup

---

## Skill Comparison Matrix

| Skill | Jira | Git | Testing | Debugging | Complexity |
|-------|------|-----|---------|-----------|------------|
| **fix-the-bug** | ✅ | ✅ | ✅ | ✅ | High |
| **read-jira** | ✅ | ❌ | ❌ | ❌ | Low |
| **debug-me** | ❌ | ✅ | ✅ | ✅ | Medium |
| **refactor-pr** | ❌ | ✅ | ❌ | ❌ | Medium |
| **add-uts** | ❌ | ✅ | ✅ | ❌ | Medium |

## Workflow Recommendations

### Bug Fixing Workflow

```
1. /read-jira          # Quick read of the issue
2. /fix-the-bug        # Complete debugging and fix
3. /add-uts            # Add additional tests if needed
```

### Code Quality Workflow

```
1. /refactor-pr        # Refactor existing code
2. /add-uts            # Add comprehensive tests
3. /debug-me           # Debug any issues found
```

### Development Workflow

```
1. /fix-the-bug        # Fix Jira-tracked bugs
2. /debug-me           # Debug ad-hoc issues
3. /add-uts            # Ensure test coverage
```

## Installation

### Install All Skills

```bash
# Navigate to the skills directory
cd "Documents/Repositories/Claude Skills Local"

# Install each skill
./INSTALL-fix-the-bug.sh
./INSTALL-read-jira.sh

# For archived skills, extract and copy
tar -xzf debug-me-skill.tar.gz -C ~/.claude/skills/
tar -xzf refactor-pr-skill.tar.gz -C ~/.claude/skills/
tar -xzf add-uts-skill.tar.gz -C ~/.claude/skills/
```

### Install Individual Skill

```bash
# Using installation script (if available)
./INSTALL-[skill-name].sh

# Manual installation from tarball
tar -xzf [skill-name]-skill.tar.gz -C ~/.claude/skills/
```

### Verify Installation

```bash
# Check installed skills
ls -la ~/.claude/skills/

# Each skill should have a SKILL.md file
ls -la ~/.claude/skills/*/SKILL.md
```

## Configuration

### Jira Integration (for fix-the-bug and read-jira)

Add to Claude MCP configuration:

```json
{
  "mcpServers": {
    "atlassian-node-mcp": {
      "command": "npx",
      "args": ["-y", "@automize-sdk/atlassian-node-mcp"],
      "env": {
        "JIRA_URL": "https://your-domain.atlassian.net",
        "JIRA_EMAIL": "your-email@example.com",
        "JIRA_API_TOKEN": "your-api-token"
      }
    }
  }
}
```

### Git Configuration (for most skills)

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## Usage Examples

### Scenario 1: Fix a Jira Bug

```bash
# Complete workflow with Jira
/fix-the-bug PROJ-1234

# Quick Jira read
/read-jira PROJ-1234
```

### Scenario 2: Debug Local Issue

```bash
# Without Jira
/debug-me Tests failing with timeout error
```

### Scenario 3: Improve Code Quality

```bash
# Refactor existing code
/refactor-pr feature/new-api

# Add tests
/add-uts feature/new-api
```

## File Structure

```
Claude Skills Local/
├── SKILLS-INDEX.md                    # This file
├── PACKAGE-MANIFEST.md                # Original read-jira manifest
├── SKILLS-SUMMARY.md                  # Summary of all skills
│
├── fix-the-bug-skill.tar.gz          # NEW
├── INSTALL-fix-the-bug.sh            # NEW
├── README-fix-the-bug.md             # NEW
├── QUICKSTART-fix-the-bug.md         # NEW
├── fix-the-bug.export.json           # NEW
│
├── read-jira-skill.tar.gz
├── INSTALL-read-jira.sh
├── README-read-jira.md
├── QUICKSTART-read-jira.md
├── read-jira.export.json
│
├── debug-me-skill.tar.gz
├── debug-me-README.md
│
├── refactor-pr-skill.tar.gz
├── refactor-pr-README.md
│
├── add-uts-skill.tar.gz
└── add-uts-README.md
```

## Getting Started

### Quick Start (New Users)

1. **Install fix-the-bug** (recommended first skill):
   ```bash
   ./INSTALL-fix-the-bug.sh
   ```

2. **Configure Jira** (if using Jira skills):
   - Set up Atlassian MCP server
   - Configure credentials

3. **Test the skill**:
   ```bash
   claude
   /fix-the-bug
   ```

### Skill Selection Guide

**Choose fix-the-bug if**:
- You have Jira tickets to fix
- Need complete debugging workflow
- Want Jira integration

**Choose debug-me if**:
- No Jira integration needed
- Local debugging only
- Quick systematic debugging

**Choose read-jira if**:
- Just need to view Jira issues
- No code changes needed
- Quick issue lookup

**Choose refactor-pr if**:
- Improving existing code
- Working with PRs
- Code quality focus

**Choose add-uts if**:
- Need test coverage
- Adding tests to existing code
- Test generation focus

## Troubleshooting

### Skills Not Showing

```bash
# Verify installation
ls -la ~/.claude/skills/

# Restart Claude CLI
# Exit and start a new session
```

### Jira Integration Issues

```bash
# Check MCP configuration
cat ~/.config/claude/claude_desktop_config.json

# Verify Atlassian MCP
npx -y @automize-sdk/atlassian-node-mcp
```

### Permission Issues

```bash
# Make install scripts executable
chmod +x INSTALL-*.sh
```

## Version Control

### Current Versions

- **fix-the-bug**: v1.0.0 (2026-03-24)
- **read-jira**: v1.0.0 (2026-03-23)
- **debug-me**: v1.0.0
- **refactor-pr**: v1.0.0
- **add-uts**: v1.0.0

### Changelog

**2026-03-24**:
- ✨ Added fix-the-bug skill v1.0.0
- 📝 Created comprehensive SKILLS-INDEX.md
- 📦 Complete exportable package

**2026-03-23**:
- ✨ Added read-jira skill v1.0.0
- 📝 Initial package manifest

## Contributing

To add a new skill to this collection:

1. Create skill directory: `~/.claude/skills/[skill-name]/`
2. Add SKILL.md and README.md
3. Create tarball: `tar -czf [skill-name]-skill.tar.gz [skill-name]/`
4. Create installation script
5. Update SKILLS-INDEX.md

## Support

- **Installation Help**: Check individual INSTALL scripts
- **Usage Questions**: Read skill-specific README files
- **Jira Issues**: Verify MCP configuration
- **Git Problems**: Check git configuration

## License

Internal use. Check with your organization for sharing policies.

---

**Ready to boost your productivity!** 🚀

Choose a skill above and run its installation script to get started.
