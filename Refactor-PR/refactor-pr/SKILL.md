---
name: refactor-pr
description: Fetch code from a GitHub PR or branch and refactor/optimize it for better quality and performance
argument-hint: <pr-number|branch-name>
allowed-tools: Bash(gh *), Bash(git *), Read, Grep, Edit
---

# Refactor PR/Branch Code

Fetch code changes from a GitHub PR or branch and provide intelligent refactoring, simplification, and optimization.

## Input Format

The user will provide one of:
- PR number: `123` or `#123`
- Branch name: `feature/new-api` or `my-branch`
- PR URL: `https://github.com/owner/repo/pull/123`

Extract the target from: **$ARGUMENTS**

## Workflow

### 1. Identify the Target

Determine if the argument is a PR number or branch name:
- If it contains only digits or starts with `#`, it's a PR number
- If it contains `/`, it's likely a branch name
- If it's a URL, extract the PR number from it

### 2. Fetch Code Information

**For Pull Requests:**
```bash
# Get PR details
gh pr view $PR_NUMBER --json title,body,headRefName,baseRefName,files

# Get the diff
gh pr diff $PR_NUMBER

# Get list of changed files
gh pr diff $PR_NUMBER --name-only
```

**For Branches:**
```bash
# Ensure we have latest refs
git fetch origin

# Get the diff against main/master
git diff origin/main...origin/$BRANCH_NAME

# Get list of changed files
git diff origin/main...origin/$BRANCH_NAME --name-only
```

### 3. Analyze Changed Files

For each file that was modified:
- Use the Read tool to read the complete current version
- Understand the context and purpose of the code
- Focus only on files that are part of the PR/branch changes

### 4. Identify Refactoring Opportunities

Look for these specific issues:

**Performance:**
- Inefficient algorithms or data structures (O(n²) where O(n) is possible)
- Unnecessary loops or iterations
- Repeated expensive operations that could be cached
- Memory leaks or excessive memory usage
- Blocking operations that could be async

**Code Quality:**
- Duplicated code blocks (DRY violations)
- Functions longer than 50 lines that should be split
- Deep nesting (more than 3-4 levels)
- Complex conditional logic that can be simplified
- Magic numbers or strings that should be constants
- **Java/Kotlin**: Verbose null checks (use Optional or Kotlin nullability), imperative loops (use streams/sequences), mutable collections where immutable would work

**Maintainability:**
- Unclear variable or function names
- Missing or inadequate error handling
- Lack of input validation at system boundaries
- Tightly coupled code that should be modular

**Modern Practices:**
- Use of deprecated APIs or patterns
- Missing type annotations (TypeScript, Python, etc.)
- Opportunities to use modern language features (destructuring, optional chaining, etc.)
- **Java**: Streams API, Optional, var keyword, records, sealed classes, pattern matching
- **Kotlin**: Nullable types, extension functions, data classes, scope functions (let, apply, run), when expressions

**Avoid:**
- Over-engineering or premature abstractions
- Adding features not requested
- Cosmetic changes that don't improve quality
- Adding comments to self-evident code

### 5. Present Findings

Create a summary with:
- **File**: The file path with line numbers
- **Issue**: What the problem is
- **Impact**: Why it matters (performance/readability/maintainability)
- **Suggestion**: What the improvement would be

Organize by priority: Critical > High > Medium > Low

Example format:
```
## Refactoring Opportunities Found

### High Priority

**src/utils/parser.ts:45-67**
- Issue: Nested loops creating O(n²) complexity
- Impact: Performance degradation with large datasets
- Suggestion: Use a Map for O(n) lookup instead

### Medium Priority

**src/api/handler.ts:123**
- Issue: Error not caught, could crash the server
- Impact: Reliability issue
- Suggestion: Add try-catch with proper error response
```

### 6. Get User Approval

Use the AskUserQuestion tool to let the user choose:
- Apply all refactorings
- Select specific files/issues to refactor
- Show detailed code examples before deciding
- Cancel and just show recommendations

### 7. Apply Refactorings

If approved:
- Make changes using the Edit tool
- Maintain existing code style and patterns
- Keep changes focused and atomic
- Only add comments where logic is complex

### 8. Verify Changes

After refactoring:
- Show a summary of what was changed
- Look for test files (check for `__tests__/`, `*.test.*`, `*.spec.*`, `tests/`)
- If tests exist, run them:
  - `npm test` or `yarn test` for JavaScript/TypeScript
  - `pytest` for Python
  - `cargo test` for Rust
  - `go test ./...` for Go
  - `mvn test` for Java (Maven)
  - `./gradlew test` or `gradle test` for Java/Kotlin (Gradle)
  - Detect build tool by checking for `pom.xml` (Maven) or `build.gradle`/`build.gradle.kts` (Gradle)
- Report test results

### 9. Offer to Commit

Ask if the user wants to commit the changes:
- Suggest a clear commit message: `refactor: optimize <file> for better performance`
- Include the Co-Authored-By trailer
- DO NOT push automatically - let the user review first

## Important Guidelines

- **Scope**: Only modify files that are part of the PR/branch changes
- **Functionality**: Preserve existing behavior - no feature changes
- **Style**: Follow the existing code conventions in the file
- **Testing**: If tests exist, ensure they pass after refactoring
- **Simplicity**: Prefer simple solutions over clever ones
- **Justification**: Every change should have a clear reason

## Example Invocations

- `/refactor-pr 123` - Refactor code from PR #123
- `/refactor-pr feature/api-optimization` - Refactor code from a branch
- `/refactor-pr https://github.com/org/repo/pull/456` - Refactor from PR URL
