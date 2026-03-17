# Claude CLI Skills - Team Sharing Guide

This guide helps you share custom Claude CLI skills with your team.

## Available Skills

### 1. Debug-Me Skill
**File:** `debug-me-skill.tar.gz` (8.4KB)
**Documentation:** `debug-me-README.md`

Systematic debugging that makes Claude debug like a senior developer.

**What it does:**
- Root cause analysis using Five Whys
- Hypothesis-driven testing
- Systematic fix implementation
- Test generation and verification
- Professional documentation

**Use when:**
- Debugging errors and bugs
- Tests are failing
- Need to understand why code behaves incorrectly
- Want systematic problem-solving

**Command:** `/debug-me <description or screenshot>`

---

### 2. Refactor-PR Skill
**File:** `refactor-pr-skill.tar.gz` (6.7KB)
**Documentation:** `refactor-pr-README.md`

Intelligent code refactoring for GitHub PRs and branches.

**What it does:**
- Fetches code from PRs or branches
- Identifies performance and quality issues
- Prioritizes improvements
- Applies refactorings safely
- Runs tests to verify changes

**Use when:**
- Code review optimization
- Performance improvements needed
- Quality improvements for PR code
- Refactoring branch changes

**Prerequisites:** GitHub CLI (`gh`) authenticated

**Command:** `/refactor-pr <pr-number|branch-name>`

---

## Quick Installation (For Team Members)

### Step 1: Download Files

Get these files from your team's shared location:
- `debug-me-skill.tar.gz`
- `refactor-pr-skill.tar.gz`
- This guide (optional)

### Step 2: Install Skills

```bash
# Create skills directory if it doesn't exist
mkdir -p ~/.claude/skills

# Extract debug-me
mkdir -p ~/.claude/skills/debug-me
cd ~/.claude/skills/debug-me
tar -xzf /path/to/debug-me-skill.tar.gz

# Extract refactor-pr
mkdir -p ~/.claude/skills/refactor-pr
cd ~/.claude/skills/refactor-pr
tar -xzf /path/to/refactor-pr-skill.tar.gz

# Verify installation
ls -la ~/.claude/skills/
```

### Step 3: Install Prerequisites (for refactor-pr)

```bash
# Install GitHub CLI
brew install gh              # macOS
# or visit: https://cli.github.com/

# Authenticate with GitHub
gh auth login
```

### Step 4: Verify Installation

```bash
# Start Claude CLI
claude

# In a new conversation, look for these skills:
# - debug-me
# - refactor-pr
```

---

## Usage Examples

### Debug-Me Examples

```bash
# With text description
/debug-me Tests failing with connection timeout

# With error message
/debug-me NullPointerException at line 45

# With screenshot (drag and drop or paste image)
/debug-me [paste screenshot]
```

### Refactor-PR Examples

```bash
# Refactor a PR
/refactor-pr 123

# Refactor a branch
/refactor-pr feature/new-api

# From PR URL
/refactor-pr https://github.com/org/repo/pull/456
```

---

## Sharing Methods

### Method 1: Internal File Share (Simple)

1. Upload tarballs to shared drive/cloud storage
2. Share download link with team
3. Team members extract to `~/.claude/skills/`

**Pros:** Simple, no Git knowledge needed
**Cons:** Manual updates

### Method 2: Git Repository (Recommended)

```bash
# Create team skills repo
mkdir claude-team-skills
cd claude-team-skills
git init

# Copy skills
cp -r ~/.claude/skills/debug-me .
cp -r ~/.claude/skills/refactor-pr .

# Add README
cat > README.md << 'EOF'
# Team Claude Skills

## Installation

```bash
git clone <this-repo-url> ~/claude-skills
ln -s ~/claude-skills/debug-me ~/.claude/skills/debug-me
ln -s ~/claude-skills/refactor-pr ~/.claude/skills/refactor-pr
```

See individual skill README.md files for usage.
EOF

# Commit and push
git add .
git commit -m "Initial skills: debug-me and refactor-pr"
git remote add origin <your-repo-url>
git push -u origin main
```

**Team installation:**
```bash
git clone <repo-url> ~/claude-skills
ln -s ~/claude-skills/debug-me ~/.claude/skills/debug-me
ln -s ~/claude-skills/refactor-pr ~/.claude/skills/refactor-pr
```

**Pros:** Easy updates (git pull), version control, collaboration
**Cons:** Requires Git setup

### Method 3: Internal Package Registry

If your organization has an internal package system (npm, pip, etc.), package the skills accordingly.

---

## Updating Skills

### For Git Repository Method

```bash
cd ~/claude-skills
git pull origin main
# Skills automatically updated via symlinks
```

### For Manual Installation Method

1. Download new tarball
2. Extract to `~/.claude/skills/<skill-name>/`
3. Overwrite existing files
4. Restart Claude CLI

---

## Customizing Skills

### Adding Team-Specific Patterns

Edit `SKILL.md` in each skill to add:
- Company coding standards
- Team-specific workflows
- Internal tools integration
- Custom validation rules

Example:
```markdown
## Team-Specific Guidelines

- Use company ESLint config
- Follow internal naming conventions
- Run company security scan after changes
```

### Creating New Skills

1. Study existing `SKILL.md` structure
2. Copy template from `debug-me` or `refactor-pr`
3. Customize workflow and tools
4. Test thoroughly
5. Share with team using same methods

---

## Troubleshooting

### Skills Not Showing Up

```bash
# Check installation
ls -la ~/.claude/skills/

# Verify SKILL.md exists in each directory
ls -la ~/.claude/skills/*/SKILL.md

# Restart Claude CLI
exit
claude
```

### GitHub CLI Issues (refactor-pr)

```bash
# Check if gh is installed
which gh

# Check authentication
gh auth status

# Re-authenticate if needed
gh auth login
```

### Permission Issues

```bash
# Fix permissions
chmod -R 755 ~/.claude/skills/
```

---

## Best Practices

### For Users
1. **Read the documentation** - Each skill has detailed README
2. **Follow the workflow** - Let Claude guide you through steps
3. **Review changes** - Always review before committing
4. **Run tests** - Verify nothing breaks
5. **Give feedback** - Report issues or suggest improvements

### For Maintainers
1. **Version skills** - Track changes and versions
2. **Document updates** - Changelog for what changed
3. **Test before sharing** - Verify skills work
4. **Collect feedback** - Improve based on team input
5. **Keep updated** - Maintain as Claude CLI evolves

---

## Skill Comparison Matrix

| Feature | debug-me | refactor-pr |
|---------|----------|-------------|
| **Purpose** | Fix bugs systematically | Optimize PR/branch code |
| **Input** | Error description/screenshot | PR number or branch name |
| **Process** | 6-phase debugging workflow | 9-phase refactoring workflow |
| **Output** | Root cause + fix + tests | Prioritized improvements + refactorings |
| **Prerequisites** | None (just Claude CLI) | GitHub CLI (`gh`) |
| **Test execution** | Yes (after fix) | Yes (after refactoring) |
| **Commit suggestion** | Yes | Yes |
| **Languages** | JS/TS, Python, Java/Kotlin, Go, Rust | JS/TS, Python, Java/Kotlin, Go, Rust |

---

## Support

- **Documentation**: See individual README files
- **Issues**: Report to team skill maintainer
- **Updates**: Check team repository/shared location
- **Questions**: Ask in team chat/channels

---

## Files Included

```
claude-skills/
├── CLAUDE-SKILLS-SHARING-GUIDE.md     (this file)
├── debug-me-skill.tar.gz              (8.4 KB)
├── debug-me-README.md                 (6.8 KB)
├── refactor-pr-skill.tar.gz           (6.7 KB)
└── refactor-pr-README.md              (10 KB)
```

---

## Version History

**Version 1.0.0** - 2026-03-17
- Initial release
- debug-me skill v1.0.0
- refactor-pr skill v1.0.0

---

## License

Internal use only. Check with your organization for sharing policies.

---

**Questions?** Contact your team's Claude CLI skills maintainer.

**Want to create a new skill?** Study the existing SKILL.md files and follow the patterns.
