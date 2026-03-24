# Fix-The-Bug Skill - Quick Start

Get started with the fix-the-bug skill in 5 minutes.

## Installation (2 minutes)

```bash
# Navigate to the skill files directory
cd path/to/claude-skills

# Run the installer
./INSTALL-fix-the-bug.sh

# Restart Claude CLI
```

## First Use (3 minutes)

### Step 1: Start Claude CLI

```bash
claude
```

### Step 2: Run the Skill

```bash
# With a Jira issue ID
/fix-the-bug WTR-12092

# Or without (will prompt you)
/fix-the-bug
```

### Step 3: Follow the Process

The skill will:

1. **Fetch Jira** (automatically)
   - Gets issue details
   - Identifies repository
   - Shows summary

2. **Debug Systematically** (guided)
   - Understands the problem
   - Finds root cause
   - Tests hypotheses
   - Implements fix

3. **Deliver Results**
   - Clean code changes
   - Tests added
   - Commit ready
   - Jira update prepared

## Common Use Cases

### Use Case 1: Production Bug

```bash
# Critical production issue
/fix-the-bug PROD-9876

# Claude will:
# - Fetch high-priority Jira issue
# - Identify production repository
# - Find and fix root cause
# - Add tests to prevent regression
# - Prepare hotfix commit
```

### Use Case 2: Test Failure

```bash
# Failing integration test
/fix-the-bug TEST-4321

# Claude will:
# - Get test failure details
# - Reproduce locally
# - Fix the failing test
# - Verify all tests pass
# - Commit with Jira reference
```

### Use Case 3: API Error

```bash
# API returning errors
/fix-the-bug API-1111

# Claude will:
# - Analyze API error from Jira
# - Trace through API code
# - Fix error handling
# - Add API tests
# - Document the fix
```

## What to Expect

### Input Required

- **Jira Issue ID** (e.g., PROJ-1234)
- **Confirmation** when asked about repository
- **Review** of proposed changes

### Output Provided

- **Jira Analysis**: Complete issue context
- **Root Cause**: Specific file:line with explanation
- **Fix**: Clean, tested code changes
- **Commit Message**: With Jira reference
- **Summary**: For updating Jira ticket

### Time Estimate

- Simple bugs: 10-15 minutes
- Medium complexity: 20-30 minutes
- Complex issues: 30-60 minutes

## Example Session

```
You: /fix-the-bug WTR-12092

Claude: Fetching Jira issue WTR-12092...

## Jira Issue: WTR-12092 - API returns 500 on null user profile
**Priority**: High | **Status**: In Progress

### Repository Analysis
**Target repository**: backend-api
**Confidence**: High
**Reasoning**: Stack trace shows ProfileProcessor class

Let me investigate the backend-api repository...

[Reads code, reproduces issue, finds root cause...]

## Root Cause
**Location**: src/profile/ProfileProcessor.java:45
**What's wrong**: Missing null check before field access

[Tests fix, adds test case...]

## Debug Summary
✅ Fixed by adding null guard
📝 Files changed: ProfileProcessor.java, ProfileProcessorTest.java
🧪 All tests passing

Ready to commit:
fix(WTR-12092): prevent NPE when processing null user profiles

Would you like me to commit these changes? (yes/no)

You: yes

Claude: Committed successfully!
Branch: fix/WTR-12092-null-profile-check
Commit: c3a8f9d

Next steps:
1. Push: git push origin fix/WTR-12092-null-profile-check
2. Create PR referencing WTR-12092
3. Update Jira to "Ready for QA"

Would you like me to help with any of these?
```

## Tips for Success

### ✅ Best Practices

1. **Have Jira ID ready** - Speeds up the process
2. **Be in the right directory** - Or be ready to specify path
3. **Review changes** - Always check before committing
4. **Update Jira** - Close the loop after fixing

### 🚫 Common Pitfalls

1. **Wrong Jira ID format** - Use PROJ-1234, not #1234
2. **Insufficient Jira details** - Add reproduction steps to Jira first
3. **Multiple issues** - Fix one Jira ticket at a time
4. **Skipping tests** - Always let the skill add tests

## Quick Reference

### Commands

```bash
/fix-the-bug JIRA-123     # Fix specific issue
/fix-the-bug              # Prompt for issue ID
```

### Workflow

```
Fetch → Understand → Analyze → Fix → Test → Document
```

### Output Files

```
fix/JIRA-KEY-description  # Git branch name
fix(JIRA-KEY): message    # Commit message format
```

## Next Steps

After your first successful fix:

1. **Read the full README** - `README-fix-the-bug.md`
2. **Explore advanced features** - Custom repository paths, complex debugging
3. **Integrate with workflow** - Combine with other skills
4. **Share feedback** - Help improve the skill

## Troubleshooting Quick Fixes

### Can't find Jira issue
```bash
# Check Jira ID format
# Should be: PROJ-1234, not PROJ1234 or #1234
```

### Can't identify repository
```bash
# Skill will ask - provide path or confirm suggestion
# Or update Jira with component/label info
```

### Skill not found
```bash
# Reinstall
./INSTALL-fix-the-bug.sh

# Restart Claude CLI
```

## Support

- **Installation issues**: Check INSTALL-fix-the-bug.sh output
- **Jira access**: Verify Atlassian MCP configuration
- **Debugging questions**: Review SKILL.md for full methodology

---

**You're ready!** Start with `/fix-the-bug` and let Claude help you fix bugs systematically.
