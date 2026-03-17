# Claude CLI Skills - Complete Collection

Your productivity toolkit for Claude CLI with 3 professional development skills.

## ✅ Skills Created

### 1. `/debug-me` - Systematic Debugging
**File:** `debug-me-skill.tar.gz` (8.4KB)

Debug like a senior developer with structured methodology.

**Key Features:**
- Root cause analysis using Five Whys
- Hypothesis-driven testing (one at a time)
- Systematic fix implementation
- Test generation and verification
- Professional documentation
- Multimodal (reads error screenshots)

**Usage:**
```bash
/debug-me <description or error>
/debug-me [paste screenshot]
```

**Best For:**
- Fixing bugs
- Test failures
- Understanding unexpected behavior
- Systematic problem-solving

---

### 2. `/refactor-pr` - Code Refactoring
**File:** `refactor-pr-skill.tar.gz` (6.7KB)

Intelligent refactoring for GitHub PRs and branches.

**Key Features:**
- Fetches code from PRs or branches
- Identifies performance/quality issues
- Prioritizes improvements (Critical → Low)
- Applies refactorings safely
- Runs tests to verify
- Suggests professional commits

**Prerequisites:** GitHub CLI (`gh`) authenticated

**Usage:**
```bash
/refactor-pr <pr-number>
/refactor-pr <branch-name>
/refactor-pr <pr-url>
```

**Best For:**
- Code review optimization
- Performance improvements
- Quality improvements
- Refactoring branch changes

---

### 3. `/add-uts` - Unit Test Generator ⭐ NEW
**File:** `add-uts-skill.tar.gz` (10KB)

Generate comprehensive unit tests for branch changes.

**Key Features:**
- Analyzes branch changes
- Generates comprehensive tests (happy path, edge cases, errors)
- Language-aware (JS/TS, Python, Java/Kotlin, Go, Rust)
- Follows AAA pattern & best practices
- Runs tests automatically
- Reports >80% coverage
- Suggests professional commits

**Usage:**
```bash
/add-uts <branch-name>
```

**Best For:**
- Adding tests before PR
- Test-driven development
- Increasing code coverage
- Ensuring code quality

---

## Quick Installation

### Install All Skills

```bash
# Create skills directory
mkdir -p ~/.claude/skills

# Extract all skills
cd ~/.claude/skills
tar -xzf /path/to/debug-me-skill.tar.gz
tar -xzf /path/to/refactor-pr-skill.tar.gz
tar -xzf /path/to/add-uts-skill.tar.gz

# Verify
ls -la ~/.claude/skills/
```

### Install refactor-pr Prerequisites

```bash
# Install GitHub CLI
brew install gh

# Authenticate
gh auth login
```

### Verify Installation

```bash
# Start Claude CLI
claude

# Skills will appear in available skills list
```

---

## Skill Comparison Matrix

| Feature | debug-me | refactor-pr | add-uts |
|---------|----------|-------------|---------|
| **Purpose** | Fix bugs | Optimize code | Generate tests |
| **Input** | Error/description | PR/branch | Branch name |
| **Prerequisites** | None | GitHub CLI | None |
| **Output** | Root cause + fix | Refactorings | Unit tests |
| **Test Execution** | Yes | Yes | Yes |
| **Commit Message** | Yes | Yes | Yes |
| **Coverage Report** | N/A | N/A | Yes |

---

## Recommended Workflow

### Development Cycle with All Skills

```bash
# 1. Create feature branch
git checkout -b feature/new-api

# 2. Implement feature
# ... write code ...

# 3. Generate unit tests
/add-uts feature/new-api
# Reviews your changes, generates comprehensive tests

# 4. Fix any bugs found
/debug-me [error or issue]
# Systematic debugging if tests reveal issues

# 5. Optimize code quality
/refactor-pr feature/new-api
# Identifies and fixes performance/quality issues

# 6. Create PR
git push origin feature/new-api
gh pr create
```

### When to Use Each Skill

**Use `/add-uts` when:**
- ✅ You finished implementing a feature
- ✅ You need tests before creating PR
- ✅ You want >80% code coverage
- ✅ You want to ensure code quality

**Use `/debug-me` when:**
- ✅ Tests are failing
- ✅ You have a bug or error
- ✅ Behavior is unexpected
- ✅ You need systematic investigation

**Use `/refactor-pr` when:**
- ✅ You want to optimize PR code
- ✅ You need performance improvements
- ✅ Code review revealed issues
- ✅ You want better code quality

---

## Complete Development Workflow Example

### Scenario: Building a User Authentication Feature

**Step 1: Development**
```bash
git checkout -b feature/user-auth
# Implement login, register, token validation
```

**Step 2: Generate Tests**
```bash
/add-uts feature/user-auth
```
```
✅ Created tests for authService.ts (16 tests, 87% coverage)
✅ Created tests for tokenValidator.ts (12 tests, 94% coverage)
✅ Created tests for authenticate.ts (10 tests, 89% coverage)
✅ 38 tests passing, 90% overall coverage
```

**Step 3: Fix Discovered Issues**
```bash
/debug-me Tests failing with "Invalid token signature"
```
```
## Root Cause
JWT secret mismatch in test environment

## Fix
Added JWT_SECRET to test setup

✅ All tests now passing
```

**Step 4: Optimize Code**
```bash
/refactor-pr feature/user-auth
```
```
## Refactoring Opportunities
- High: O(n²) loop in token validation → Use Map (O(n))
- Medium: Magic number for token expiry → Named constant
- Low: Can use optional chaining

✅ Applied all refactorings
✅ Tests still passing
✅ Performance improved 3x
```

**Step 5: Create PR**
```bash
git push origin feature/user-auth
gh pr create
```

**Result:** Professional, well-tested, optimized code ready for review! 🚀

---

## File Sizes

| Skill | Archive Size | Documentation |
|-------|-------------|---------------|
| debug-me | 8.4 KB | Included |
| refactor-pr | 6.7 KB | Included |
| add-uts | 10 KB | Included |
| **Total** | **25.1 KB** | Full docs |

---

## Language Support

All skills support:
- ✅ **JavaScript/TypeScript** - Jest, Vitest, Node.js
- ✅ **Python** - pytest, unittest
- ✅ **Java** - JUnit 5, Maven, Gradle
- ✅ **Kotlin** - JUnit 5, Gradle, MockK
- ✅ **Go** - testing package, table-driven tests
- ✅ **Rust** - cargo test, built-in testing

---

## Team Sharing

### Option 1: Share Archive Files

Send your team:
- `debug-me-skill.tar.gz`
- `refactor-pr-skill.tar.gz`
- `add-uts-skill.tar.gz`
- Individual README files

### Option 2: Git Repository (Recommended)

```bash
cd ~/Documents/Repositories
mkdir claude-team-skills
cd claude-team-skills

# Copy all skills
cp -r ~/.claude/skills/debug-me .
cp -r ~/.claude/skills/refactor-pr .
cp -r ~/.claude/skills/add-uts .

# Add this summary as README
cp SKILLS-SUMMARY.md README.md

# Initialize and push
git init
git add .
git commit -m "Add Claude CLI productivity skills"
git remote add origin <your-repo-url>
git push -u origin main
```

**Team installation:**
```bash
git clone <repo-url> ~/claude-skills
ln -s ~/claude-skills/debug-me ~/.claude/skills/debug-me
ln -s ~/claude-skills/refactor-pr ~/.claude/skills/refactor-pr
ln -s ~/claude-skills/add-uts ~/.claude/skills/add-uts
```

---

## Pro Tips

### 1. Use in Sequence
Run `/add-uts` → `/debug-me` → `/refactor-pr` for comprehensive quality

### 2. Before Every PR
Always run `/add-uts` before creating a PR to ensure tests

### 3. Screenshot Debugging
Paste error screenshots directly into `/debug-me` for faster diagnosis

### 4. Coverage Goals
Set CI/CD to require >80% coverage (what `/add-uts` aims for)

### 5. Combine Skills
Use `/refactor-pr` after `/add-uts` to optimize both code and tests

---

## Success Metrics

After using these skills, you should see:

**Code Quality:**
- ✅ >80% test coverage
- ✅ Faster debugging (systematic approach)
- ✅ Better code performance
- ✅ Fewer bugs in production

**Development Speed:**
- ✅ Faster test writing (automated)
- ✅ Faster debugging (structured)
- ✅ Faster reviews (pre-optimized)
- ✅ Fewer back-and-forth in PRs

**Team Benefits:**
- ✅ Consistent code quality
- ✅ Better documentation
- ✅ Shared best practices
- ✅ Reduced technical debt

---

## Troubleshooting

### Skills Not Showing Up
```bash
ls -la ~/.claude/skills/*/SKILL.md
# Should show all three SKILL.md files
```

### GitHub CLI Issues (refactor-pr)
```bash
gh auth status
gh auth login  # if needed
```

### Test Framework Issues (add-uts)
Ensure your project has a test framework installed:
- JS/TS: `npm install -D jest` or `vitest`
- Python: `pip install pytest`
- Java: JUnit in pom.xml or build.gradle

---

## Version Information

**Created:** 2026-03-17
**Skills Version:** 1.0.0
**Compatible with:** Claude CLI with skills support

---

## What's Next?

### Additional Suggested Skills

Want more productivity? Consider these:

1. **commit-smart** - Generate conventional commit messages
2. **review-pr** - Comprehensive PR security & quality review
3. **doc-gen** - Auto-generate documentation
4. **security-audit** - Security vulnerability scanner
5. **perf-analyze** - Performance bottleneck finder

Let me know if you'd like any of these created!

---

## Support

- **Documentation**: See individual skill README files
- **Issues**: Report to your skill maintainer
- **Updates**: Check team repository
- **Questions**: Ask in team channels

---

## Files Included

```
claude-skills/
├── debug-me-skill.tar.gz          (8.4 KB)
├── refactor-pr-skill.tar.gz       (6.7 KB)
├── add-uts-skill.tar.gz           (10 KB)
├── add-uts-README.md              (8.1 KB)
└── SKILLS-SUMMARY.md              (this file)
```

---

**Happy Coding!** 🚀

These skills will transform your development workflow. Use them together for maximum productivity and code quality.

---

**Quick Commands Reference:**

```bash
/debug-me <issue>           # Debug systematically
/refactor-pr <pr-or-branch> # Optimize code
/add-uts <branch>           # Generate tests

# Example workflow:
/add-uts feature/new-api    # Add tests first
/debug-me [if issues]       # Fix any bugs found
/refactor-pr feature/new-api # Optimize before PR
```
