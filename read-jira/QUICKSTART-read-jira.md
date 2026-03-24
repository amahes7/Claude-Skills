# Read Jira Skill - Quick Start Guide

## Installation (30 seconds)

```bash
# Run the installer
./INSTALL-read-jira.sh

# Or copy manually
cp read-jira.md ~/.claude/skills/
```

## Configuration (2 minutes)

Add to Claude MCP config:

```json
{
  "mcpServers": {
    "atlassian-node-mcp": {
      "command": "npx",
      "args": ["-y", "@automize-sdk/atlassian-node-mcp"],
      "env": {
        "JIRA_URL": "https://your-domain.atlassian.net",
        "JIRA_EMAIL": "your-email@example.com",
        "JIRA_API_TOKEN": "your-api-token-here"
      }
    }
  }
}
```

### Get Jira API Token
1. Visit: https://id.atlassian.com/manage-profile/security/api-tokens
2. Create token → Copy token → Paste in config above

## Usage

```
/read-jira
```

Enter issue ID when prompted (e.g., `WTR-12092`)

## Output Example

```
**Issue Key**: WTR-12092
**Title**: Implement user authentication
**Description**: Add OAuth2 authentication...
**Status**: In Progress
**Assignee**: John Doe
**Priority**: High
```

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Skill not found | Copy to `~/.claude/skills/` and restart Claude |
| Auth failed | Regenerate API token and update config |
| Issue not found | Verify issue ID and permissions |

## Full Documentation

See `README-read-jira.md` for complete documentation.

---

**That's it!** You're ready to read Jira issues from Claude Code.
