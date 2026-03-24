# Fix-The-Bug Skill

A comprehensive Claude CLI skill that fetches Jira issues, identifies repositories, and systematically fixes bugs using senior developer methodology.

## Overview

**fix-the-bug** combines Jira integration with systematic debugging to provide a complete workflow from ticket to fix.

### Key Features

- 🎫 **Jira Integration** - Fetches and analyzes Jira issues
- 🔍 **Smart Repository Detection** - Identifies which repo has the issue
- 🛠️ **Systematic Debugging** - 6-phase senior dev methodology
- 📝 **Jira References** - Links commits, branches, and PRs to tickets
- ✅ **Complete Testing** - Adds tests based on Jira scenarios
- 🔄 **Close the Loop** - Helps update Jira after fixing

## Installation

### Quick Install

```bash
# Navigate to the directory containing the skill files
cd path/to/skill-files

# Run the installation script
./INSTALL-fix-the-bug.sh
```

### Manual Install

```bash
# Extract the archive
mkdir -p ~/.claude/skills
tar -xzf fix-the-bug-skill.tar.gz -C ~/.claude/skills/

# Verify installation
ls -la ~/.claude/skills/fix-the-bug/SKILL.md
```

### Verify

After installation, restart Claude CLI. The skill will appear in the available skills list.

## Usage

### Basic Usage

```bash
# With Jira issue ID
/fix-the-bug WTR-12092

# Without ID (will prompt)
/fix-the-bug
```

### Example Workflow

```
User: /fix-the-bug WTR-12092

Claude:
[Fetches Jira issue]

## Jira Issue: WTR-12092 - API returns 500 on null user profile
**Priority**: High | **Status**: In Progress

### Repository Analysis
**Target repository**: backend-api
**Confidence**: High

[Performs systematic debugging...]

## Root Cause
**Location**: src/profile/ProfileProcessor.java:45
**What's wrong**: validate() doesn't handle null input

[Tests hypotheses, implements fix...]

## Debug Summary
**Solution**: Added null check before accessing profile fields

### Files Changed
- src/profile/ProfileProcessor.java:45
- test/profile/ProfileProcessorTest.java

Ready to commit with message:
fix(WTR-12092): prevent NPE when processing null user profiles
```

## How It Works

### Phase 0: Fetch Jira (5 min)
- Gets Jira issue details
- Identifies target repository
- Extracts technical information
- Analyzes reproduction steps

### Phase 1: Understand (10 min)
- Combines Jira info with code investigation
- Reproduces using Jira steps
- Defines success criteria

### Phase 2: Root Cause (15 min)
- Five Whys analysis
- Traces execution path
- Connects to Jira report

### Phase 3: Hypotheses (5 min)
- Brainstorms solutions
- Ranks by likelihood
- Considers Jira suggestions

### Phase 4: Test (Iterative)
- Creates branch: `fix/JIRA-KEY-desc`
- Tests systematically
- Verifies against Jira criteria

### Phase 5: Implement (10 min)
- Cleans up fix
- Adds tests
- Code review checklist

### Phase 6: Document (5 min)
- Commits with Jira reference
- Provides debug summary
- Prepares Jira update

## Requirements

### Essential
- **Claude CLI** with skills support
- **Atlassian MCP Server** configured and authenticated
- **Git** repository
- **Jira Access** to your organization's instance

### Optional but Recommended
- Local development environment
- Test framework setup
- CI/CD pipeline

## Configuration

### Jira Setup

Ensure your Atlassian MCP server is configured. The skill uses these MCP tools:
- `mcp__atlassian-node-mcp__getJiraIssue`
- `mcp__atlassian-node-mcp__searchJiraIssuesUsingJql`

### Git Setup

The skill creates branches and commits. Ensure your git config is set:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

## What You Get

### Jira Integration
- Complete issue context
- Technical details extraction
- Repository identification
- Reproduction steps
- Acceptance criteria

### Systematic Debugging
- Structured methodology
- Hypothesis testing
- Root cause analysis
- Complete documentation

### Clean Output
- Branch: `fix/JIRA-KEY-description`
- Commit: `fix(JIRA-KEY): description`
- Tests based on Jira scenario
- Summary for Jira update

## Examples

### Example 1: NullPointerException

```bash
/fix-the-bug BACKEND-1234
```

Output:
- Fetches Jira issue about NPE
- Identifies backend-api repository
- Finds null check missing
- Adds null guard
- Creates test case
- Commits: `fix(BACKEND-1234): add null check in ProfileProcessor`

### Example 2: API Timeout

```bash
/fix-the-bug API-5678
```

Output:
- Fetches timeout issue from Jira
- Analyzes stack traces
- Identifies connection pool exhaustion
- Increases pool size and adds timeout
- Tests with load
- Commits: `fix(API-5678): configure connection pool for high load`

### Example 3: Integration Test Failure

```bash
/fix-the-bug TEST-9012
```

Output:
- Gets test failure details from Jira
- Reproduces locally
- Finds race condition
- Adds synchronization
- Updates test
- Commits: `fix(TEST-9012): resolve race condition in async handler`

## Best Practices

### ✅ DO
- Provide Jira issue ID when possible
- Read entire Jira ticket before starting
- Verify correct repository
- Follow the systematic process
- Reference Jira in all commits
- Update Jira after fixing

### ❌ DON'T
- Skip reading Jira details
- Work in wrong repository
- Make changes without understanding
- Fix unrelated issues (scope creep)
- Forget Jira references
- Leave Jira without updates

## Troubleshooting

### Skill Not Found

```bash
# Check installation
ls -la ~/.claude/skills/fix-the-bug/SKILL.md

# Reinstall if missing
./INSTALL-fix-the-bug.sh

# Restart Claude CLI
```

### Can't Fetch Jira

**Error**: "Unable to fetch Jira issue"

**Solutions**:
1. Verify Atlassian MCP server is running
2. Check Jira authentication
3. Confirm you have access to the Jira instance
4. Check Jira issue ID format (e.g., PROJ-1234)

### Wrong Repository Identified

The skill will ask for confirmation if confidence is not high. You can:
- Confirm the identified repository
- Specify a different repository path
- Check Jira components/labels for accuracy

### Jira Access Denied

Ensure you have:
- Valid Jira credentials
- Access to the specific Jira project
- Permissions to view the issue

## Advanced Usage

### Custom Repository Path

If the skill can't identify the repository, it will prompt:

```
Claude: I found these clues in Jira: [backend-api, ProfileProcessor]
        Which repository should I investigate?

User: /path/to/backend-api
```

### Multiple Repositories

For issues spanning multiple repositories:
1. Fix the primary issue first
2. Note related changes needed
3. Create separate Jira sub-tasks if needed
4. Run `/fix-the-bug` for each sub-task

### Complex Issues

For complex issues:
- The skill will take more time in Phase 2 (Root Cause)
- May test multiple hypotheses
- Will document all attempts
- Focuses on systematic approach over speed

## Integration with Other Skills

### Complementary Skills

- **read-jira** - For just reading Jira without fixing
- **debug-me** - For debugging without Jira integration
- **refactor-pr** - For improving code after bug fix

### Workflow Example

```bash
# First, read the Jira issue
/read-jira WTR-12092

# Then, fix the bug
/fix-the-bug WTR-12092

# After fix, refactor if needed
/refactor-pr
```

## Version

- **Version**: 1.0.0
- **Created**: 2026-03-24
- **Author**: Claude CLI Skills
- **License**: Internal use

## Support

For issues or questions:
1. Check the troubleshooting section
2. Verify your environment setup
3. Review the SKILL.md file
4. Check Claude CLI documentation

## Changelog

### v1.0.0 (2026-03-24)
- Initial release
- Jira integration
- 6-phase debugging methodology
- Repository identification
- Complete workflow from ticket to fix
- Jira reference in commits and branches
- Test generation
- Documentation and summaries

## File Structure

```
fix-the-bug/
├── SKILL.md          # Skill instructions (16KB)
└── README.md         # User documentation (9.5KB)
```

## Contributing

This skill can be customized:
- Modify SKILL.md for different workflows
- Adjust Jira field extraction
- Add custom commit message formats
- Extend repository identification logic

## Credits

Built on top of:
- **debug-me** skill methodology
- **Atlassian MCP** for Jira integration
- **Claude CLI** skills framework

---

**Remember**: *"Fix the code, fix the ticket, close the loop."*
