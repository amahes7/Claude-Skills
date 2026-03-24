# Add-UTs Skill for Claude CLI

An intelligent unit test generator that analyzes code changes in a branch and creates comprehensive, production-ready unit tests with proper coverage.

## What This Skill Does

This skill transforms Claude into a test generation expert that:

- ✅ **Analyzes branch changes** - Identifies all modified source files
- ✅ **Generates comprehensive tests** - Happy path, edge cases, error scenarios
- ✅ **Language-aware** - JavaScript/TypeScript, Python, Java/Kotlin, Go, Rust
- ✅ **Follows best practices** - AAA pattern, proper mocking, descriptive names
- ✅ **Runs tests automatically** - Verifies all tests pass
- ✅ **Reports coverage** - Aims for >80% code coverage
- ✅ **Suggests commits** - Professional test commit messages

## Installation

### Method 1: Manual Installation (Recommended)

```bash
# 1. Create the skills directory (if it doesn't exist)
mkdir -p ~/.claude/skills

# 2. Copy the add-uts directory
cp -r /path/to/add-uts ~/.claude/skills/

# 3. Verify installation
ls -la ~/.claude/skills/add-uts
```

### Method 2: From Archive

```bash
# 1. Create the skill directory
mkdir -p ~/.claude/skills/add-uts

# 2. Extract the archive
cd ~/.claude/skills/add-uts
tar -xzf /path/to/add-uts-skill.tar.gz

# 3. Verify the SKILL.md file exists
ls -la SKILL.md
```

### Method 3: From Git Repository

```bash
# 1. Clone the repository
git clone <repository-url> ~/claude-skills

# 2. Create symlink to Claude skills directory
ln -s ~/claude-skills/add-uts ~/.claude/skills/add-uts

# 3. Verify
ls -la ~/.claude/skills/add-uts
```

### Prerequisites

- **Git**: For fetching branch changes
- **Test framework**: Jest, pytest, JUnit, etc. (based on your project)
- **Claude CLI**: With skills support

### Verify Installation

After installation, start Claude CLI:

```bash
claude
```

Look for `add-uts` in the available skills list.

## Usage

### Basic Usage

```bash
/add-uts <branch-name>
```

### Examples

**Generate tests for feature branch:**
```
/add-uts feature/user-authentication
```

**Generate tests for bug fix:**
```
/add-uts fix/validation-error
```

**Generate tests for refactored code:**
```
/add-uts refactor/payment-service
```

## Features

### 11-Phase Test Generation Workflow

1. **Validate Branch** - Ensure branch exists, fetch changes
2. **Filter Source Files** - Exclude existing tests, focus on implementation
3. **Analyze Files** - Understand code structure and logic
4. **Generate Scenarios** - Identify testable units and edge cases
5. **Create Test Content** - Write tests following best practices
6. **Determine Location** - Place tests in appropriate directories
7. **Present Plan** - Show what will be generated
8. **Get Approval** - User reviews and approves
9. **Generate Tests** - Create all test files
10. **Run Tests** - Execute and verify all pass
11. **Offer Commit** - Suggest professional commit message

### Test Scenarios Generated

**Happy Path Tests:**
- Valid inputs produce expected outputs
- Normal operation scenarios
- Successful API calls

**Edge Case Tests:**
- Boundary values (0, -1, MAX_INT, empty string)
- Null/undefined/None inputs
- Empty collections ([], {}, "")
- Single-item collections
- Maximum/minimum values

**Error Case Tests:**
- Invalid inputs
- Missing required parameters
- Type mismatches
- Out-of-range values
- Network failures
- Database errors

**Integration Points:**
- Mock external dependencies
- Database operations
- API calls
- File system operations
- Time-dependent code

### Language Support

#### JavaScript/TypeScript (Jest/Vitest)
- Describe blocks for grouping
- beforeEach/afterEach setup
- Async/await testing
- Module mocking with jest.mock()
- Expect assertions

#### Python (pytest)
- Test classes and functions
- Fixtures for setup
- Parametrized tests
- Context managers
- Mock decorators

#### Java (JUnit 5)
- @Nested classes
- @DisplayName annotations
- @ParameterizedTest
- Mockito mocking
- Assertions

#### Kotlin (JUnit 5)
- Test classes
- Kotlin test DSL
- Data-driven tests
- MockK mocking
- Idiomatic Kotlin tests

#### Go (testing)
- Table-driven tests
- Subtests with t.Run()
- Interface-based mocking
- Benchmark tests
- Example tests

#### Rust (built-in)
- #[cfg(test)] modules
- #[test] functions
- #[should_panic] for errors
- assert! macros
- Integration tests

## Example Session

```
You: /add-uts feature/user-authentication

Claude: Analyzing branch feature/user-authentication...

## Branch Summary
**Base:** main
**Files changed:** 5 (3 source files, 2 config files)

## Source Files Needing Tests

1. src/api/authService.ts
2. src/utils/tokenValidator.ts
3. src/middleware/authenticate.ts

## Unit Test Generation Plan

### src/api/authService.ts
**Functions to test:**
- `login(email, password)` - User login
- `register(userData)` - User registration
- `refreshToken(token)` - Token refresh
- `logout(userId)` - User logout

**Test scenarios:** 16 tests
- Happy path: 4 tests
- Edge cases: 7 tests (empty email, weak password, etc.)
- Error cases: 5 tests (invalid credentials, expired token, etc.)

**Test file:** `src/api/__tests__/authService.test.ts`
**Mocks needed:** Database, JWT library, Email service

### Total: 3 files, 38 tests

What would you like to do?
1. Generate all tests
2. Select specific files
3. Show example test first
4. Cancel

You: 1

Claude: Generating tests...

✅ Created src/api/__tests__/authService.test.ts
✅ Created src/utils/__tests__/tokenValidator.test.ts
✅ Created src/middleware/__tests__/authenticate.test.ts

Running tests... npm test

✅ All 38 tests passing (2.4s)

## Coverage Report
- Overall: 90% line coverage, 85.7% branch coverage ✅

Would you like me to commit these tests?
```

## Requirements

- **Git repository**: Must be inside a Git repo
- **Test framework**: Installed and configured
- **Claude CLI**: With skills support

## Test Quality Standards

### What Gets Tested

✅ **Public APIs and exported functions**
✅ **Business logic and calculations**
✅ **Input validation and error handling**
✅ **Edge cases and boundary conditions**
✅ **Integration points with mocks**

### Best Practices Applied

- **AAA Pattern:** Arrange → Act → Assert
- **Descriptive names:** `should return user when valid credentials provided`
- **One assertion per test:** Test one behavior
- **Proper mocking:** External dependencies isolated
- **Fast tests:** No network/DB calls
- **Isolated tests:** No dependencies between tests
- **Coverage goals:** >80% lines, >70% branches

## Coverage Goals

| Metric | Target | Excellent |
|--------|--------|-----------|
| Line Coverage | >80% | >90% |
| Branch Coverage | >70% | >85% |
| Function Coverage | 100% | 100% |
| Critical Paths | 100% | 100% |

## Best Practices

### ✅ DO:
- Run `/add-uts` before creating PR
- Review generated tests for accuracy
- Verify all tests pass locally
- Check coverage reports
- Commit tests with descriptive message

### ❌ DON'T:
- Run on branches without code changes
- Skip reviewing generated tests
- Commit tests that don't pass
- Ignore low coverage warnings
- Use for configuration-only changes

## Troubleshooting

### No source files found

**Solution:**
```bash
# Check what files changed
git diff origin/main...origin/<branch> --name-only
```

### Tests failing after generation

**Solution:**
- Review test assumptions
- Check if mocks are correct
- Verify function signatures

### Low coverage

**Solution:**
- Add more edge case tests
- Test error paths
- Ensure all branches tested

## Support & Updates

- Report issues to your team's skill maintainer
- Keep skills updated from the shared repository

## Version

**Version:** 1.0.0
**Created:** 2026-03-17
**Compatible with:** Claude CLI with skills support

---

## Quick Reference Card

```
USAGE:
/add-uts <branch-name>           # Generate tests for branch

GENERATES:
- Happy path tests (valid inputs)
- Edge case tests (boundaries, null, empty)
- Error case tests (invalid, missing, wrong type)
- Integration mocks (DB, API, file system)

COVERAGE GOALS:
- Line coverage: >80%
- Branch coverage: >70%
- Function coverage: 100%
```

---

**Remember:** *"Code without tests is broken by design."*

**Pro Tip:** Run `/add-uts` before creating your PR to ensure comprehensive test coverage!
