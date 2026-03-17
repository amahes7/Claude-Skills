# Refactor-PR Skill for Claude CLI

An intelligent code refactoring skill that fetches code from GitHub PRs or branches and provides professional refactoring, optimization, and quality improvements.

## What This Skill Does

This skill transforms Claude into a code review expert that:

- ✅ **Fetches code from PRs/branches** - Works directly with GitHub
- ✅ **Identifies refactoring opportunities** - Performance, quality, maintainability
- ✅ **Prioritizes improvements** - Critical → High → Medium → Low
- ✅ **Applies refactorings safely** - Preserves functionality, runs tests
- ✅ **Language-aware optimizations** - JavaScript/TypeScript, Python, Java/Kotlin, Go, Rust
- ✅ **Suggests commit messages** - Professional, descriptive commits

## Installation

### Method 1: Manual Installation (Recommended)

```bash
# 1. Create the skills directory (if it doesn't exist)
mkdir -p ~/.claude/skills

# 2. Copy the refactor-pr directory
cp -r /path/to/refactor-pr ~/.claude/skills/

# 3. Verify installation
ls -la ~/.claude/skills/refactor-pr
```

### Method 2: From Archive

```bash
# 1. Create the skill directory
mkdir -p ~/.claude/skills/refactor-pr

# 2. Extract the archive
cd ~/.claude/skills/refactor-pr
tar -xzf /path/to/refactor-pr-skill.tar.gz

# 3. Verify the SKILL.md file exists
ls -la SKILL.md
```

### Method 3: From Git Repository

```bash
# 1. Clone the repository
git clone <repository-url> ~/claude-skills

# 2. Create symlink to Claude skills directory
ln -s ~/claude-skills/refactor-pr ~/.claude/skills/refactor-pr

# 3. Verify
ls -la ~/.claude/skills/refactor-pr
```

### Prerequisites

This skill requires:
- **GitHub CLI (`gh`)**: For fetching PR information
  ```bash
  # Install gh
  brew install gh          # macOS
  # or follow: https://cli.github.com/

  # Authenticate
  gh auth login
  ```
- **Git**: For branch operations
- **Claude CLI**: With skills support

### Verify Installation

After installation, start Claude CLI:

```bash
claude
```

Look for `refactor-pr` in the available skills list.

## Usage

### Basic Usage

```bash
/refactor-pr <pr-number|branch-name|pr-url>
```

### Examples

**Refactor a PR by number:**
```
/refactor-pr 123
/refactor-pr #456
```

**Refactor a branch:**
```
/refactor-pr feature/new-api
/refactor-pr fix/performance-issue
```

**Refactor from PR URL:**
```
/refactor-pr https://github.com/org/repo/pull/789
```

## Features

### 9-Phase Refactoring Workflow

1. **Identify Target** - Parse PR number or branch name
2. **Fetch Code** - Get diff, changed files, PR details
3. **Analyze Files** - Read and understand all modified files
4. **Identify Opportunities** - Find performance, quality, maintainability issues
5. **Present Findings** - Prioritized list with file:line references
6. **Get Approval** - User chooses what to refactor
7. **Apply Refactorings** - Surgical, focused changes
8. **Verify Changes** - Run tests, ensure nothing broke
9. **Offer to Commit** - Suggest professional commit message

### What Gets Analyzed

**Performance Issues:**
- Inefficient algorithms (O(n²) → O(n))
- Unnecessary loops or iterations
- Repeated expensive operations
- Memory leaks
- Blocking operations that could be async

**Code Quality Issues:**
- Duplicated code (DRY violations)
- Functions longer than 50 lines
- Deep nesting (>3-4 levels)
- Complex conditional logic
- Magic numbers/strings

**Maintainability Issues:**
- Unclear variable/function names
- Missing error handling
- Lack of input validation
- Tightly coupled code

**Modern Practices:**
- Deprecated APIs
- Missing type annotations
- Opportunities for modern language features
- Language-specific improvements:
  - **Java**: Streams, Optional, var, records, pattern matching
  - **Kotlin**: Nullable types, extension functions, data classes, scope functions
  - **JavaScript/TypeScript**: Destructuring, optional chaining, async/await
  - **Python**: List comprehensions, type hints, context managers
  - **Go**: Interfaces, goroutines, defer
  - **Rust**: Iterators, pattern matching, error handling

### What Gets Avoided

- ❌ Over-engineering or premature abstractions
- ❌ Adding features not requested
- ❌ Cosmetic changes without quality impact
- ❌ Adding comments to self-evident code
- ❌ Changing functionality or behavior

## Example Session

```
You: /refactor-pr 123

Claude: Fetching PR #123...

## PR Summary
**Title:** Add user profile caching
**Branch:** feature/profile-cache → main
**Files changed:** 3

## Refactoring Opportunities Found

### High Priority

**src/cache/UserCache.ts:45-67**
- Issue: Nested loops creating O(n²) complexity
- Impact: Performance degrades with >1000 users
- Suggestion: Use Map for O(n) lookup

**src/api/profile.ts:89**
- Issue: Async operation not awaited
- Impact: Race condition, potential data corruption
- Suggestion: Add await before cache.set()

### Medium Priority

**src/cache/UserCache.ts:23**
- Issue: Magic number 3600 (TTL)
- Impact: Hard to maintain, unclear meaning
- Suggestion: Extract to named constant CACHE_TTL_SECONDS

### Low Priority

**src/types/User.ts:12-20**
- Issue: Type definition can use TypeScript utility types
- Impact: More concise, standard patterns
- Suggestion: Use Partial<User> instead of custom type

---

What would you like to do?
1. Apply all refactorings
2. Select specific issues to fix
3. Show detailed code examples
4. Cancel (just show recommendations)

You: 1

Claude: Applying refactorings...

✅ Refactored src/cache/UserCache.ts
   - Optimized lookup algorithm (O(n²) → O(n))
   - Extracted CACHE_TTL_SECONDS constant

✅ Fixed src/api/profile.ts
   - Added await to cache.set() call

✅ Improved src/types/User.ts
   - Used TypeScript Partial utility type

Running tests... npm test

✅ All 47 tests passing

## Summary
- Files changed: 3
- Performance improvements: 2
- Code quality fixes: 2
- Lines changed: +12, -18

Would you like me to commit these changes?

Suggested commit:
```
refactor: optimize user cache and fix async handling

- Improved cache lookup from O(n²) to O(n) using Map
- Fixed race condition by awaiting cache.set()
- Extracted magic number to CACHE_TTL_SECONDS constant
- Simplified types using TypeScript utilities

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
```
```

## Requirements

- **GitHub CLI**: Authenticated with `gh auth login`
- **Git repository**: Must be inside a Git repo
- **Claude CLI**: With skills support
- **Tests** (optional): Will run if detected

## Language-Specific Optimizations

### JavaScript/TypeScript
- Modern ES6+ features
- Async/await over callbacks
- Optional chaining (?.)
- Nullish coalescing (??)
- TypeScript strict types
- Jest/Mocha test execution

### Python
- List/dict comprehensions
- Type hints
- Context managers
- Pythonic idioms
- pytest integration

### Java
- Streams API instead of loops
- Optional instead of null checks
- var for local variables
- Records for data classes
- Pattern matching (Java 17+)
- Maven/Gradle test runners

### Kotlin
- Nullable types (T?)
- Extension functions
- Data classes
- Scope functions (let, apply, run, also)
- when expressions
- Sequences for lazy evaluation

### Go
- Interfaces for abstraction
- Goroutines for concurrency
- Defer for cleanup
- Error handling patterns
- go test execution

### Rust
- Iterators over loops
- Pattern matching
- Result/Option types
- Ownership patterns
- cargo test integration

## Best Practices

### ✅ DO:
- Review PR/branch code that needs optimization
- Let Claude identify issues systematically
- Review suggested changes before applying
- Run tests after refactoring
- Use for code quality improvements

### ❌ DON'T:
- Use for adding new features (not refactoring)
- Expect changes to functionality (behavior preserved)
- Skip testing after refactorings
- Apply to non-Git repositories
- Use without GitHub CLI for PRs

## Tips for Best Results

1. **Be specific**: Provide PR number or exact branch name
2. **Review findings**: Check the prioritized list before applying
3. **Run tests**: Always verify tests pass after refactoring
4. **Selective application**: You can choose specific issues to fix
5. **Commit separately**: Keep refactorings in separate commits from features

## Comparison with Other Skills

| Skill | Purpose | When to Use |
|-------|---------|-------------|
| `/refactor-pr` | Optimize existing PR/branch code | Code review, performance improvements |
| `/debug-me` | Fix bugs systematically | When something is broken |
| `/simplify` | Review changed code | After making changes yourself |

## Troubleshooting

### "gh: command not found"

Install GitHub CLI:
```bash
brew install gh          # macOS
# or visit: https://cli.github.com/
```

Then authenticate:
```bash
gh auth login
```

### "Not in a git repository"

Navigate to your Git repository:
```bash
cd /path/to/your/repo
claude
```

### Skill not showing up

```bash
# Check if skill exists
ls -la ~/.claude/skills/refactor-pr/SKILL.md

# Restart Claude CLI
```

### PR not found

Ensure you're in the correct repository and the PR number exists:
```bash
gh pr view 123
```

## Configuration

### Allowed Tools

This skill uses:
- `gh` commands (GitHub CLI)
- `git` commands (Git operations)
- `Read` (Read files)
- `Grep` (Search code)
- `Edit` (Apply refactorings)

### Permissions

No special permissions needed beyond standard file operations and Git/GitHub access.

## Support & Updates

- Report issues to your team's skill maintainer
- Suggest improvements via your internal process
- Keep skills updated from the shared repository

## Version

**Version:** 1.0.0
**Created:** 2026-03-17
**Compatible with:** Claude CLI with skills support

## License

Internal use only. Check with your organization for sharing policies.

---

## Quick Reference Card

```
USAGE:
/refactor-pr <pr-number>         # Refactor PR #123
/refactor-pr <branch-name>       # Refactor feature/new-api
/refactor-pr <pr-url>            # Refactor from URL

WORKFLOW:
1. Fetch → 2. Analyze → 3. Identify Issues
4. Present Findings → 5. Get Approval → 6. Apply
7. Verify Tests → 8. Suggest Commit

ANALYZES:
- Performance (algorithms, loops, caching)
- Code Quality (DRY, complexity, naming)
- Maintainability (error handling, coupling)
- Modern Practices (language features)

OUTPUTS:
- Prioritized issues (Critical → Low)
- File:line references
- Impact assessment
- Applied refactorings
- Test results
- Commit message suggestion
```

---

**Remember:** *"Any fool can write code that a computer can understand. Good programmers write code that humans can understand."* - Martin Fowler
