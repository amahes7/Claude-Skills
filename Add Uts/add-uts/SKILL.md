---
name: add-uts
description: Generate comprehensive unit tests for code changes in a branch
argument-hint: <branch-name>
allowed-tools: Bash(git *), Read, Grep, Edit, Write, AskUserQuestion
---

# Add Unit Tests for Branch Changes

Generate comprehensive, production-ready unit tests for all code changes in a branch. Analyzes modified files, identifies test scenarios, and creates test files with proper coverage.

## Input Format

The user will provide a branch name: **$ARGUMENTS**

Examples:
- `feature/new-api`
- `fix/user-validation`
- `refactor/payment-service`

## Workflow

### 1. Validate and Fetch Branch Information

**Check if branch exists:**
```bash
# Fetch latest from remote
git fetch origin

# Verify branch exists
git rev-parse --verify origin/$BRANCH_NAME
```

**Get changed files:**
```bash
# Get diff against main/master
git diff origin/main...origin/$BRANCH_NAME --name-only

# Get detailed diff
git diff origin/main...origin/$BRANCH_NAME
```

### 2. Filter Source Files (Exclude Test Files)

**Identify source files only:**
- Exclude existing test files: `*.test.*`, `*.spec.*`, `__tests__/*`, `tests/*`, `*_test.*`, `*Test.*`
- Focus on implementation files: `.ts`, `.js`, `.py`, `.java`, `.kt`, `.go`, `.rs`
- Skip configuration files: `package.json`, `config.*`, `*.config.*`
- Skip build/dist files

**Create list of files needing tests:**
```
Files to test:
- src/api/userService.ts
- src/utils/validator.py
- src/models/Payment.java
```

### 3. Analyze Each Source File

For each source file that was modified:

**Read the file completely:**
- Use Read tool to get full file content
- Understand the context and purpose

**Identify testable units:**
- **Functions/Methods:** All public functions and their logic
- **Classes:** Constructor, public methods, edge cases
- **API endpoints:** Request handling, validation, error cases
- **Business logic:** Calculations, transformations, validations
- **Edge cases:** Null/undefined, empty arrays, boundary values
- **Error handling:** Exception cases, validation failures

**Determine test framework:**
- **JavaScript/TypeScript:** Jest, Mocha, Vitest
- **Python:** pytest, unittest
- **Java:** JUnit 5
- **Kotlin:** JUnit 5 + Kotlin test
- **Go:** testing package
- **Rust:** built-in test framework

### 4. Generate Test Scenarios

For each testable unit, create scenarios following the **AAA pattern** (Arrange-Act-Assert):

**Test types to include:**

1. **Happy Path Tests:**
   - Valid inputs produce expected outputs
   - Normal operation scenarios

2. **Edge Case Tests:**
   - Boundary values (0, -1, MAX_INT, empty string)
   - Null/undefined/None inputs
   - Empty collections ([], {}, "")
   - Single-item collections

3. **Error Case Tests:**
   - Invalid inputs
   - Missing required parameters
   - Type mismatches
   - Out-of-range values

4. **Integration Points:**
   - Mock external dependencies
   - Database calls
   - API calls
   - File system operations

**Test naming convention:**
```
describe('FunctionName') or test('should do something when condition')

Examples:
- "should return user when valid ID provided"
- "should throw error when email is invalid"
- "should handle empty array correctly"
- "should return null when user not found"
```

### 5. Generate Test File Content

**Follow language-specific patterns:**

#### JavaScript/TypeScript (Jest)
```typescript
import { functionName } from './sourceFile';
import { MockDependency } from './__mocks__/dependency';

describe('FunctionName', () => {
  // Setup
  beforeEach(() => {
    // Reset mocks
  });

  describe('Happy Path', () => {
    it('should return expected result when given valid input', () => {
      // Arrange
      const input = { id: 1, name: 'test' };

      // Act
      const result = functionName(input);

      // Assert
      expect(result).toBe(expected);
    });
  });

  describe('Edge Cases', () => {
    it('should handle null input gracefully', () => {
      expect(() => functionName(null)).toThrow('Input cannot be null');
    });

    it('should return empty array when no results found', () => {
      const result = functionName([]);
      expect(result).toEqual([]);
    });
  });

  describe('Error Cases', () => {
    it('should throw error when required field is missing', () => {
      expect(() => functionName({ id: 1 })).toThrow('Name is required');
    });
  });
});
```

#### Python (pytest)
```python
import pytest
from source_file import function_name

class TestFunctionName:
    """Tests for function_name"""

    def test_should_return_expected_result_with_valid_input(self):
        """Happy path: valid input produces expected output"""
        # Arrange
        input_data = {'id': 1, 'name': 'test'}

        # Act
        result = function_name(input_data)

        # Assert
        assert result == expected_value

    def test_should_handle_none_input(self):
        """Edge case: None input should raise ValueError"""
        with pytest.raises(ValueError, match="Input cannot be None"):
            function_name(None)

    def test_should_return_empty_list_when_no_results(self):
        """Edge case: empty input returns empty list"""
        result = function_name([])
        assert result == []

    @pytest.mark.parametrize("invalid_input", [
        {},
        {'id': None},
        {'name': ''},
    ])
    def test_should_reject_invalid_input(self, invalid_input):
        """Error case: invalid inputs should raise ValueError"""
        with pytest.raises(ValueError):
            function_name(invalid_input)
```

#### Java (JUnit 5)
```java
import org.junit.jupiter.api.*;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

class ClassNameTest {

    private ClassName subject;

    @BeforeEach
    void setUp() {
        subject = new ClassName();
    }

    @Nested
    @DisplayName("Happy Path Tests")
    class HappyPath {
        @Test
        @DisplayName("should return expected result when given valid input")
        void shouldReturnExpectedResultWithValidInput() {
            // Arrange
            var input = new Input(1, "test");

            // Act
            var result = subject.methodName(input);

            // Assert
            assertEquals(expected, result);
        }
    }

    @Nested
    @DisplayName("Edge Cases")
    class EdgeCases {
        @Test
        @DisplayName("should handle null input")
        void shouldHandleNullInput() {
            assertThrows(IllegalArgumentException.class,
                () -> subject.methodName(null));
        }

        @ParameterizedTest
        @ValueSource(ints = {0, -1, Integer.MIN_VALUE})
        @DisplayName("should handle boundary values")
        void shouldHandleBoundaryValues(int value) {
            assertDoesNotThrow(() -> subject.methodName(value));
        }
    }
}
```

#### Go (testing)
```go
package mypackage

import (
    "testing"
)

func TestFunctionName_HappyPath(t *testing.T) {
    // Arrange
    input := Input{ID: 1, Name: "test"}
    expected := "expected result"

    // Act
    result := FunctionName(input)

    // Assert
    if result != expected {
        t.Errorf("Expected %s, got %s", expected, result)
    }
}

func TestFunctionName_NilInput(t *testing.T) {
    // Act & Assert
    _, err := FunctionName(nil)
    if err == nil {
        t.Error("Expected error for nil input, got nil")
    }
}

func TestFunctionName_EdgeCases(t *testing.T) {
    tests := []struct {
        name     string
        input    Input
        expected string
        wantErr  bool
    }{
        {"empty string", Input{ID: 1, Name: ""}, "", true},
        {"zero ID", Input{ID: 0, Name: "test"}, "", true},
        {"valid input", Input{ID: 1, Name: "test"}, "expected", false},
    }

    for _, tt := range tests {
        t.Run(tt.name, func(t *testing.T) {
            result, err := FunctionName(tt.input)
            if (err != nil) != tt.wantErr {
                t.Errorf("wantErr %v, got error %v", tt.wantErr, err)
            }
            if result != tt.expected {
                t.Errorf("expected %s, got %s", tt.expected, result)
            }
        })
    }
}
```

### 6. Determine Test File Location

**Follow project conventions:**

**JavaScript/TypeScript:**
- `__tests__/<filename>.test.ts` (Jest convention)
- `<filename>.test.ts` (Next to source file)
- `<filename>.spec.ts` (Angular/Vitest)

**Python:**
- `tests/test_<filename>.py`
- `test_<filename>.py` (Next to source file)

**Java/Kotlin:**
- `src/test/java/<package>/ClassNameTest.java`
- `src/test/kotlin/<package>/ClassNameTest.kt`

**Go:**
- `<filename>_test.go` (Same directory as source)

**Rust:**
- `tests/<filename>.rs` or inline `#[cfg(test)]` modules

**Detection logic:**
```bash
# Check existing test structure
if [ -d "tests/" ]; then echo "tests/ directory"; fi
if [ -d "__tests__/" ]; then echo "__tests__/ directory"; fi
if [ -d "src/test/" ]; then echo "src/test/ directory"; fi

# Find existing test files
find . -name "*.test.*" -o -name "*.spec.*" -o -name "*_test.*"
```

### 7. Present Test Plan

Create a summary before generating:

```markdown
## Unit Test Generation Plan

### Files to Test

**src/api/userService.ts**
- Functions: `createUser`, `updateUser`, `deleteUser`, `findUserById`
- Test scenarios: 12 tests (4 happy path, 5 edge cases, 3 error cases)
- Test file: `src/api/__tests__/userService.test.ts`
- Mocks needed: Database, Email service

**src/utils/validator.py**
- Functions: `validate_email`, `validate_phone`, `sanitize_input`
- Test scenarios: 15 tests (3 happy path, 8 edge cases, 4 error cases)
- Test file: `tests/test_validator.py`
- Mocks needed: None

**Total:** 2 files, 27 tests

### Coverage Goals
- Line coverage: >80%
- Branch coverage: >70%
- Function coverage: 100%
```

### 8. Get User Approval

Use AskUserQuestion to let user choose:
- Generate all tests
- Select specific files to test
- Customize test scenarios
- Show example test before generating all
- Cancel

### 9. Generate Test Files

If approved:

**For each source file:**
1. Analyze code structure
2. Generate test file content
3. Use Write tool to create test file
4. Show summary of what was created

**Best practices:**
- Use descriptive test names
- Follow AAA pattern (Arrange-Act-Assert)
- Mock external dependencies
- Test one thing per test
- Include test descriptions/comments
- Use proper assertions
- Group related tests (describe blocks)

### 10. Run Tests

**Detect test command:**
```bash
# JavaScript/TypeScript
if [ -f "package.json" ]; then
  if grep -q "jest" package.json; then
    npm test -- <test-file>
  elif grep -q "vitest" package.json; then
    npm run test -- <test-file>
  fi
fi

# Python
if [ -f "pytest.ini" ] || [ -f "pyproject.toml" ]; then
  pytest tests/
elif [ -f "setup.py" ]; then
  python -m pytest tests/
fi

# Java (Maven)
if [ -f "pom.xml" ]; then
  mvn test -Dtest=ClassNameTest
fi

# Java/Kotlin (Gradle)
if [ -f "build.gradle" ] || [ -f "build.gradle.kts" ]; then
  ./gradlew test --tests ClassNameTest
fi

# Go
if [ -f "go.mod" ]; then
  go test ./... -v
fi

# Rust
if [ -f "Cargo.toml" ]; then
  cargo test
fi
```

**Run tests and report results:**
```
Running tests...

✅ src/api/__tests__/userService.test.ts
   12/12 tests passing
   Coverage: 85% lines, 78% branches

✅ tests/test_validator.py
   15/15 tests passing
   Coverage: 92% lines, 88% branches

Summary:
✅ All 27 tests passing
✅ 2 test files created
📊 Average coverage: 88.5%
```

### 11. Offer to Commit

Ask if user wants to commit test files:

**Suggested commit message:**
```
test: add unit tests for <branch-name> changes

- Added tests for UserService (12 tests, 85% coverage)
- Added tests for validator (15 tests, 92% coverage)
- All tests passing
- Total coverage: 88.5%

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
```

**DO NOT commit automatically** - always ask first.

## Important Guidelines

### Test Quality Standards

**DO:**
- ✅ Test public APIs and exported functions
- ✅ Cover happy path, edge cases, and error cases
- ✅ Use descriptive test names
- ✅ Mock external dependencies (DB, APIs, file system)
- ✅ Follow existing test patterns in project
- ✅ Aim for >80% code coverage
- ✅ Keep tests fast and isolated
- ✅ Use appropriate assertions
- ✅ Test one behavior per test

**DON'T:**
- ❌ Test private/internal functions (unless necessary)
- ❌ Create tests that depend on each other
- ❌ Test framework code or third-party libraries
- ❌ Write tests without assertions
- ❌ Use hard-coded values without explanation
- ❌ Create flaky or timing-dependent tests
- ❌ Test getters/setters unless they have logic
- ❌ Duplicate tests

### Coverage Goals

- **Line coverage:** >80%
- **Branch coverage:** >70%
- **Function coverage:** 100% of public functions
- **Critical paths:** 100% coverage

### Mocking Strategy

**When to mock:**
- Database calls
- External API calls
- File system operations
- Time-dependent operations (Date.now(), etc.)
- Network requests
- Authentication/authorization

**How to mock:**
- **Jest:** `jest.mock()`, `jest.fn()`
- **pytest:** `unittest.mock`, `pytest-mock`
- **Java:** Mockito
- **Go:** Interfaces + test implementations
- **Rust:** Trait objects + test implementations

## Language-Specific Patterns

### JavaScript/TypeScript Best Practices
- Use `describe` blocks to group related tests
- Use `beforeEach`/`afterEach` for setup/teardown
- Mock modules with `jest.mock()`
- Use `expect().toBe()` for primitives, `.toEqual()` for objects
- Test async code with `async/await` or `.resolves/.rejects`

### Python Best Practices
- Use `pytest` fixtures for setup
- Use `pytest.mark.parametrize` for multiple inputs
- Use `pytest.raises` for exception testing
- Use `@patch` decorator for mocking
- Organize tests in classes for related tests

### Java/Kotlin Best Practices
- Use `@Nested` classes to group tests
- Use `@DisplayName` for readable test names
- Use `@ParameterizedTest` for multiple inputs
- Use Mockito for mocking dependencies
- Use `@BeforeEach`/`@AfterEach` for setup

### Go Best Practices
- Table-driven tests for multiple scenarios
- Use `t.Run()` for subtests
- Use interfaces for dependency injection
- Test errors explicitly
- Benchmark performance-critical code

### Rust Best Practices
- Unit tests in same file with `#[cfg(test)]`
- Integration tests in `tests/` directory
- Use `#[should_panic]` for error tests
- Test with `Result<T, E>` return types
- Use `assert_eq!` and `assert!` macros

## Example Invocations

- `/add-uts feature/new-api` - Generate tests for feature branch
- `/add-uts fix/validation-bug` - Generate tests for bug fix
- `/add-uts refactor/payment-service` - Generate tests for refactored code

## Success Criteria

Tests are considered successfully generated when:
- ✅ All modified source files have corresponding test files
- ✅ Tests cover happy path, edge cases, and error scenarios
- ✅ All generated tests pass
- ✅ Code coverage meets or exceeds 80%
- ✅ Tests follow project conventions
- ✅ External dependencies are properly mocked
- ✅ Test names are descriptive and clear
