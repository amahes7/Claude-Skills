---
name: debug-me
description: Systematic Debugging - Makes Claude debug like a senior dev. Root cause → hypotheses → fixes → documentation.
argument-hint: [describe issue or error]
allowed-tools: Read, Bash(git *), Grep, Glob, Edit, LSP, AskUserQuestion
---

# Systematic Debugging

Debug like a senior developer. No random stabbing, no guess-and-check. Follow a structured methodology: understand → hypothesize → test → fix → document.

## Input Format

The user will provide: **$ARGUMENTS**

This can be:
- **Text descriptions**: "Tests failing with connection timeout"
- **Error messages**: Copy-paste stack traces, error logs
- **Images/Screenshots**: Error dialogs, stack traces, test failures
- **Nothing**: Just `/debug-me` when context is obvious

Claude Code is multimodal and can read images to extract error details, line numbers, file paths, and context.

---

## Phase 1: Understand the Problem (10 minutes)

Before touching ANY code, fully understand what's broken.

### 1.1 Gather Context

**Collect ALL available information:**

Use these tools:
- **Read**: Error messages, logs, stack traces, related source files
- **Bash**: `git log --oneline -20` for recent changes
- **Bash**: `git blame <file>` to see who changed what
- **Grep**: Search for error messages in codebase
- **Bash**: Check running processes, ports, environment

**Pro tip:** If the user provided screenshots of errors, read them carefully - they often contain more context than copy-pasted text.

### 1.2 Reproduce the Issue

**CRITICAL**: Can you make it happen reliably?

- Minimal reproduction steps
- Exact inputs that trigger it
- Environment details (OS, versions, config)
- Frequency (always, intermittent, specific conditions)

### 1.3 Define Success Criteria

**What does "fixed" look like?**

- Expected behavior vs actual behavior
- How will you verify it's fixed?
- What tests should pass?

### 1.4 Initial Analysis

Create a summary:

```
## Problem Summary

**What's broken:** [One sentence]

**Error/Symptom:**
[Exact error message or behavior]

**When it happens:**
[Conditions/triggers]

**Expected behavior:**
[What should happen]

**Environment:**
- Language/Framework:
- Version:
- OS:
- Other relevant details:

**Recent changes:**
[Related commits/PRs]
```

---

## Phase 2: Root Cause Analysis (15 minutes)

Find the ACTUAL problem, not just symptoms.

### 2.1 The Five Whys Technique

Ask "why" repeatedly to drill down:

1. Why is this failing? → [Answer]
2. Why does that cause failure? → [Answer]
3. Why does that happen? → [Answer]
4. Why is that the case? → [Answer]
5. Why is that occurring? → [ROOT CAUSE]

### 2.2 Trace the Execution Path

**Follow the code path systematically:**

1. Entry point → Where does the request/call start?
2. Data flow → How does data move through the system?
3. Failure point → Where does it actually break?
4. Dependencies → What external systems/libs are involved?

Use tools:
- **Read**: Follow code from entry point to error
- **Grep**: Find all usages of relevant functions/variables
- **LSP**: Jump to definitions, find references
- **Bash**: Run code with debug flags/verbose logging

### 2.3 Examine the Crime Scene

**Look at the exact location where it breaks:**

- Read the file containing the error (full context)
- Check surrounding code (don't just focus on one line)
- Look at recent changes to that file (`git log -p <file>`)
- Check related files (imports, callers, callees)

### 2.4 Check Assumptions

**Question everything:**

- Is the data in the format you expect?
- Are dependencies installed/configured correctly?
- Are environment variables set?
- Is the database/service actually running?
- Are there permission issues?

```bash
# Verify assumptions with actual checks:
# - Print/log actual values
# - Check file existence
# - Verify network connectivity
# - Confirm service status
```

### 2.5 Root Cause Statement

Write a clear, specific root cause:

```
## Root Cause

**Location:** [File:line or component]

**What's wrong:** [Specific technical issue]

**Why it causes the symptom:** [Clear explanation]

**Why it exists:** [How did this bug get here?]
```

---

## Phase 3: Generate Hypotheses (5 minutes)

Create a list of potential fixes, ranked by likelihood.

### 3.1 Brainstorm Solutions

For each potential fix, document:

**Hypothesis format:**
```
### Hypothesis [N]: [One-line description]

**What to change:** [Specific change]

**Why it might work:** [Reasoning]

**Risk level:** Low/Medium/High

**Time to test:** [Est. minutes]

**How to verify:** [Specific test]
```

### 3.2 Prioritize

Order hypotheses by:
1. Likelihood of success (based on root cause)
2. Risk (prefer low-risk changes first)
3. Time to test (quick wins first)

**Example:**
```
## Hypotheses (Ranked)

### 1. Fix null pointer check [HIGH confidence, LOW risk]
- Change: Add null check before access
- Why: Stack trace shows NPE at line 45
- Test: Run with previous failing input

### 2. Update dependency version [MEDIUM confidence, MEDIUM risk]
- Change: Upgrade lib from 2.1 → 2.3
- Why: GitHub issue shows fix in 2.3
- Test: Update and run integration tests
```

---

## Phase 4: Test Hypotheses (Iterative)

Test one hypothesis at a time, starting with highest ranked.

### 4.1 Before Making Changes

**CRITICAL: Create a checkpoint**

```bash
# If changes aren't committed:
git stash save "pre-debug checkpoint"

# Or create a branch:
git checkout -b debug/<issue-name>
```

### 4.2 Test One Hypothesis

For each hypothesis:

1. **Make the change** (minimal, surgical)
2. **Document what you changed**
3. **Run the reproduction case**
4. **Check if it's fixed**
5. **Run related tests**
6. **Document the result**

**Test result format:**
```
### Test: Hypothesis [N]

**Changed:** [What you modified]

**Result:** ✅ Fixed / ❌ Not fixed / ⚠️ Partial

**Evidence:** [Output, test results, etc.]

**Side effects:** [Any new issues?]

**Next action:** [Keep/Revert/Modify]
```

### 4.3 If Hypothesis Fails

**Don't stack changes!**

- Revert the change completely
- Document why it didn't work
- Move to next hypothesis
- Update your understanding based on new info

```bash
# Clean revert
git checkout -- <files>
# or
git stash pop
```

### 4.4 If Hypothesis Succeeds

**Verify thoroughly:**

- ✅ Original error is gone
- ✅ Expected behavior restored
- ✅ No new errors introduced
- ✅ Related functionality still works
- ✅ Tests pass

---

## Phase 5: Implement the Fix (10 minutes)

You found what works. Now do it properly.

### 5.1 Clean Implementation

**Make the fix production-ready:**

- Remove debug code/logging (unless needed)
- Add proper error handling
- Add input validation where needed
- Follow code style/conventions
- Keep changes minimal and focused

### 5.2 Add Tests

**Prevent regression:**

- Add test case that reproduces original bug
- Verify test fails without fix
- Verify test passes with fix
- Add edge case tests if applicable

**Test file patterns:**
- `__tests__/*.test.ts` (Jest/JavaScript)
- `*_test.go` (Go)
- `test_*.py` (Python pytest)
- `*Test.java` or `*Test.kt` (JUnit/JVM)
- `tests/*.rs` (Rust)

**Run tests:**
```bash
# Detect and run appropriate tests:
# - npm test / yarn test (JavaScript/TypeScript)
# - pytest (Python)
# - cargo test (Rust)
# - go test ./... (Go)
# - mvn test (Maven) or ./gradlew test (Gradle)
```

### 5.3 Code Review Checklist

**Before committing, verify:**

- [ ] Fix addresses root cause (not symptom)
- [ ] Changes are minimal and focused
- [ ] No unrelated changes included
- [ ] Error handling is appropriate
- [ ] Code follows project conventions
- [ ] Comments explain WHY, not WHAT (if needed)
- [ ] No debug code left behind
- [ ] Tests added/updated
- [ ] All tests pass

---

## Phase 6: Document Everything (5 minutes)

Senior devs leave a paper trail.

### 6.1 Commit Message

Use this format:

```
fix: [concise description of what was broken]

Root cause: [One sentence explaining the actual problem]

[Optional: More context if needed - symptoms observed,
why the fix works, tradeoffs made, etc.]

Fixes #[issue-number]

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
```

**Example:**
```
fix: prevent NPE when processing null user profiles

Root cause: ProfileProcessor.validate() didn't handle null input,
causing NullPointerException when optional profile data was missing.

Added null check before accessing profile fields and return early
with appropriate error message.

Fixes #1234

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
```

### 6.2 Create Debug Summary

Present to the user:

```markdown
## Debug Summary: [Issue Name]

**Time spent:** [X minutes]

### Problem
[What was broken]

### Root Cause
[Technical explanation with file:line references]

### Solution
[What was changed]

### Hypotheses Tested
1. ❌ [Failed hypothesis] - [Why it didn't work]
2. ✅ [Successful hypothesis] - [Why it worked]

### Files Changed
- `path/to/file.ext:line` - [What changed]

### Prevention
[How to avoid this in the future - tests added, patterns to follow]
```

### 6.3 Offer to Commit

Use AskUserQuestion to ask if the user wants to:
- Commit the changes now
- Review changes first
- Make additional modifications

**DO NOT commit automatically** - always ask first.

---

## Anti-Patterns to Avoid

### ❌ Don't Do This:

1. **Random changes:** "Let me try changing this and see what happens"
2. **Stacking changes:** Making multiple changes before testing
3. **Ignoring reproduction:** "It works on my machine, ship it"
4. **Fixing symptoms:** Catching errors without fixing root cause
5. **No testing:** "It looks fine" without running code
6. **Skipping documentation:** "I'll remember this" (you won't)
7. **Scope creep:** "While I'm here, let me refactor this other thing"
8. **Debug code in commits:** `console.log`, `print()`, commented-out code
9. **Vague commits:** "fix bug" or "update code"

### ✅ Do This Instead:

1. **Understand first, code second:** Know what's wrong before fixing
2. **One hypothesis at a time:** Clean state between tests
3. **Reliable reproduction:** If you can't reproduce it, you can't fix it
4. **Fix root causes:** Understand why, not just what
5. **Test everything:** Automated tests + manual verification
6. **Document decisions:** Future you will thank present you
7. **Stay focused:** Fix the bug, nothing else
8. **Clean commits:** Production-ready code only
9. **Descriptive messages:** Explain the WHY

---

## Workflow Quick Reference

```
1. UNDERSTAND (10 min)
   ├─ Read error messages/logs completely
   ├─ Reproduce reliably
   ├─ Define success criteria
   └─ Summarize problem

2. ROOT CAUSE (15 min)
   ├─ Five Whys
   ├─ Trace execution path
   ├─ Examine failure point
   ├─ Check assumptions
   └─ State root cause clearly

3. HYPOTHESIZE (5 min)
   ├─ Brainstorm solutions
   ├─ Document each hypothesis
   └─ Rank by likelihood/risk/time

4. TEST (Iterative)
   ├─ Create checkpoint (git stash/branch)
   ├─ Test highest-ranked hypothesis
   ├─ Document result
   ├─ If fails → revert & next hypothesis
   └─ If succeeds → verify thoroughly

5. IMPLEMENT (10 min)
   ├─ Clean up the fix
   ├─ Add tests
   └─ Code review checklist

6. DOCUMENT (5 min)
   ├─ Descriptive commit message
   ├─ Debug summary for user
   └─ Ask about committing
```

---

## Language-Specific Debug Tools

### JavaScript/TypeScript
```bash
# Enable debug logging
NODE_ENV=development DEBUG=* node app.js

# Verbose test output
npm test -- --verbose
```

### Python
```bash
# Verbose logging
PYTHONVERBOSE=1 python script.py

# Show warnings
python -W all script.py
```

### Java/Kotlin
```bash
# Gradle tests with stack traces
./gradlew test --stacktrace --info

# Maven tests
mvn test -X
```

### Go
```bash
# Race detector
go test -race ./...

# Verbose output
go test -v ./...
```

### Rust
```bash
# Backtrace
RUST_BACKTRACE=1 cargo run

# Full backtrace
RUST_BACKTRACE=full cargo test
```

---

## Tips for Complex Bugs

### For Intermittent Issues
- Add extensive logging around failure point
- Look for race conditions
- Check for timing dependencies
- Test with different loads/timings

### For "Works on My Machine"
- Compare environments (deps, config, data)
- Check environment variables
- Verify versions match
- Look at Docker/container differences

### For Performance Issues
- Profile before optimizing
- Use proper benchmarking tools
- Check for N+1 queries
- Look for memory leaks

---

## Remember

> "Hours of debugging can save you minutes of reading documentation."
> — Senior Dev Wisdom

**The best debuggers:**
- Are methodical, not heroic
- Document their process
- Learn from each bug
- Leave the codebase better than they found it

**Be that debugger.**
