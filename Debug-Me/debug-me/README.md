# Debug-Me Skill for Claude CLI

A systematic debugging skill that makes Claude debug like a senior developer. No random changes, no guess-and-check. Follow a structured methodology: **understand → root cause → hypotheses → test → fix → document**.

## What This Skill Does

This skill transforms Claude into a methodical debugging partner that:

- ✅ **Finds root causes** - Not just symptoms
- ✅ **Tests hypotheses systematically** - One at a time, with clear documentation
- ✅ **Documents everything** - Clear commit messages and debug summaries
- ✅ **Adds tests** - Prevents regression
- ✅ **Works with images** - Can read screenshots of stack traces and errors
- ✅ **Language-aware** - Supports JavaScript/TypeScript, Python, Java/Kotlin, Go, Rust

## Installation

### Method 1: Manual Installation (Recommended)

```bash
# 1. Create the skills directory (if it doesn't exist)
mkdir -p ~/.claude/skills

# 2. Copy the debug-me directory
cp -r /path/to/debug-me ~/.claude/skills/

# 3. Verify installation
ls -la ~/.claude/skills/debug-me
```

### Method 2: From Archive

```bash
# 1. Create the skill directory
mkdir -p ~/.claude/skills/debug-me

# 2. Extract the archive
cd ~/.claude/skills/debug-me
tar -xzf /path/to/debug-me-skill.tar.gz

# 3. Verify the SKILL.md file exists
ls -la SKILL.md
```

### Method 3: From Git Repository

```bash
# 1. Clone the repository
git clone <repository-url> ~/claude-skills

# 2. Create symlink to Claude skills directory
ln -s ~/claude-skills/debug-me ~/.claude/skills/debug-me

# 3. Verify
ls -la ~/.claude/skills/debug-me
```

### Verify Installation

After installation, start Claude CLI and check if the skill is available:

```bash
claude
```

Then look for `debug-me` in the available skills list when you start a new conversation.

## Usage

### Basic Usage

```bash
/debug-me <description of issue>
```

### Examples

**With text description:**
```
/debug-me Tests failing with connection timeout error
```

**With error message:**
```
/debug-me Getting NullPointerException at UserService.java:45
```

**With screenshot:**
```
/debug-me [paste or drag-drop screenshot of stack trace]
```

**Without arguments (when context is obvious):**
```
/debug-me
```

## Features

### 6-Phase Debugging Methodology

1. **Understand (10 min)** - Gather context, reproduce issue, define success
2. **Root Cause (15 min)** - Five Whys, trace execution, examine code
3. **Hypotheses (5 min)** - Brainstorm and rank potential fixes
4. **Test (Iterative)** - Test hypotheses one at a time
5. **Implement (10 min)** - Clean fix, add tests, verify
6. **Document (5 min)** - Clear commit message, debug summary

### Key Capabilities

- **Multimodal**: Reads screenshots of errors, stack traces, and logs
- **Root cause analysis**: Uses Five Whys and execution tracing
- **Hypothesis testing**: Tests fixes systematically with documentation
- **Test generation**: Adds tests to prevent regression
- **Language support**: JavaScript/TypeScript, Python, Java/Kotlin, Go, Rust
- **Git integration**: Creates checkpoints, suggests commits
- **Anti-patterns**: Avoids random changes and scope creep

### What You Get

**Problem Summary:**
- Clear statement of what's broken
- Error messages and symptoms
- Environment details
- Recent changes analysis

**Root Cause Analysis:**
- Specific file and line numbers
- Technical explanation
- Why the bug exists

**Systematic Testing:**
- Ranked hypotheses
- Test results for each attempt
- Clear documentation

**Clean Fix:**
- Minimal, focused changes
- Tests added
- Code review checklist
- Professional commit message

## Example Session

```
You: /debug-me Tests failing with "connection refused" error

Claude:
## Problem Summary
**What's broken:** API integration tests timing out

**Error/Symptom:**
Error: connect ECONNREFUSED 127.0.0.1:3000
    at TCPConnectWrap.afterConnect

[... reads test files, traces code, finds root cause ...]

## Root Cause
**Location:** test/api.test.ts:15
**What's wrong:** Test server not starting before tests run
**Why:** Missing await on server.start() call

## Hypotheses (Ranked)
1. Add await to server.start() [HIGH confidence, LOW risk]
2. Increase test timeout [MEDIUM confidence, LOW risk]

[... tests hypothesis 1, fixes issue, adds test ...]

## Debug Summary
✅ Fixed: Added await to server startup in tests
📝 Files changed: test/api.test.ts:15
🧪 Tests: All 24 tests passing

Would you like me to commit these changes?
```

## Requirements

- **Claude CLI**: Version with skills support
- **Git**: For version control features (optional but recommended)
- **Project**: Any codebase with bugs to debug

## Language-Specific Features

### JavaScript/TypeScript
- npm/yarn test execution
- Node debug flags
- Jest/Mocha support

### Python
- pytest integration
- Python debugger (pdb)
- Verbose logging

### Java/Kotlin
- Maven/Gradle test runners
- Stack trace analysis
- JUnit support

### Go
- Race detector
- Verbose test output
- Benchmark support

### Rust
- Backtrace analysis
- Cargo test integration
- Clippy suggestions

## Best Practices

### ✅ DO:
- Use for bugs, errors, test failures
- Provide error messages or screenshots
- Let Claude follow the systematic process
- Review fixes before committing

### ❌ DON'T:
- Use for feature development (use regular Claude)
- Use for refactoring working code (use `/refactor-pr`)
- Skip the reproduction step
- Make random changes without testing

## Tips for Best Results

1. **Be specific**: "API returns 500 error" is better than "something's broken"
2. **Include context**: Recent changes, environment details, when it started
3. **Provide screenshots**: Images of stack traces often have more context
4. **Trust the process**: Let Claude go through all phases systematically
5. **Review fixes**: Always review changes before committing

## Troubleshooting

### Skill not showing up?

```bash
# Check if skill exists
ls -la ~/.claude/skills/debug-me/SKILL.md

# Restart Claude CLI
# Exit current session and start fresh
```

### SKILL.md not found?

Ensure you extracted/copied the entire `debug-me` directory, not just files.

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
/debug-me <issue>          # Start debugging
/debug-me [screenshot]     # Debug with image
/debug-me                  # Debug current issue

WORKFLOW:
1. Understand → 2. Root Cause → 3. Hypotheses
4. Test → 5. Implement → 6. Document

OUTPUTS:
- Problem summary
- Root cause analysis
- Hypothesis testing log
- Clean fix + tests
- Commit message
```

---

**Remember:** *"Hours of debugging can save you minutes of reading documentation."* - Senior Dev Wisdom
