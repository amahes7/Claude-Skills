# Read Jira Skill Documentation

## Overview
The Read Jira skill enables Claude Code to fetch and display Jira issue details directly from your Atlassian Jira server. This skill streamlines the process of retrieving issue information without leaving your development environment.

## Features
- Interactive prompting for Jira issue ID
- Fetches comprehensive issue details from Atlassian Jira
- Displays key information in a clean, readable format
- Works with any Jira issue key (e.g., WTR-12092, PROJ-123)

## Prerequisites

### Required Tools
1. **Atlassian Node MCP Server**: This skill requires the `atlassian-node-mcp` server to be installed and configured
2. **Jira Access**: Valid credentials for your Atlassian Jira instance

### MCP Server Setup
You need to configure the Atlassian MCP server in your Claude Code settings. Add the following to your MCP configuration:

```json
{
  "mcpServers": {
    "atlassian-node-mcp": {
      "command": "npx",
      "args": ["-y", "@automize-sdk/atlassian-node-mcp"],
      "env": {
        "JIRA_URL": "https://your-domain.atlassian.net",
        "JIRA_EMAIL": "your-email@example.com",
        "JIRA_API_TOKEN": "your-api-token"
      }
    }
  }
}
```

### Getting Jira API Token
1. Go to https://id.atlassian.com/manage-profile/security/api-tokens
2. Click "Create API token"
3. Give it a descriptive name (e.g., "Claude Code MCP")
4. Copy the token and add it to your MCP configuration

## Installation

1. Copy `read-jira.md` to your Claude Code skills directory:
   - Default location: `~/.claude/skills/`
   - Or project-specific: `<your-project>/.claude/skills/`

2. Ensure the Atlassian MCP server is configured (see Prerequisites above)

3. Restart Claude Code or reload the skills

## Usage

### Basic Usage
Simply invoke the skill using the `/read-jira` command (or whatever name you've given it):

```
/read-jira
```

Claude will then:
1. Ask you for the Jira issue ID
2. Fetch the issue details from your Jira server
3. Display the formatted information

### Example Interaction
```
User: /read-jira

Claude: What is the Jira issue ID you want to read?

User: WTR-12092

Claude:
**Issue Key**: WTR-12092
**Title**: Implement user authentication feature
**Description**: Add OAuth2 authentication to the application...
**Status**: In Progress
**Assignee**: John Doe
**Priority**: High
```

## Displayed Information

The skill extracts and displays the following fields:
- **Issue Key**: The unique identifier (e.g., WTR-12092)
- **Title**: Summary of the issue
- **Description**: Detailed description of the issue
- **Status**: Current status (e.g., Open, In Progress, Done)
- **Assignee**: Person assigned to the issue (if any)
- **Priority**: Issue priority level

## Customization

You can modify `read-jira.md` to:
- Add more fields (e.g., reporter, created date, labels)
- Change the output format
- Add filtering or validation logic
- Customize the prompt message

### Additional Fields Available
The Jira API provides many more fields you could add:
- `fields.reporter.displayName` - Who reported the issue
- `fields.created` - Creation date
- `fields.updated` - Last update date
- `fields.labels` - Issue labels
- `fields.components` - Associated components
- `fields.fixVersions` - Target fix versions
- `fields.comment.comments` - Issue comments

## Troubleshooting

### Skill Not Found
- Verify the skill file is in the correct directory
- Check the file has the `.md` extension
- Restart Claude Code

### MCP Server Connection Issues
- Verify your Jira URL is correct (include https://)
- Check your API token is valid and not expired
- Ensure the Atlassian MCP server package is installed
- Check MCP server logs for connection errors

### Issue Not Found
- Verify the issue ID exists in your Jira instance
- Check you have permissions to view the issue
- Ensure the project key is correct

### Authentication Errors
- Regenerate your Jira API token
- Verify your email address matches your Jira account
- Check if your Jira instance requires additional authentication

## Technical Details

### Tool Used
The skill uses the `mcp__atlassian-node-mcp__getJiraIssue` tool provided by the Atlassian Node MCP server.

### API Endpoint
The MCP server internally calls the Jira REST API v2/v3:
- Endpoint: `GET /rest/api/2/issue/{issueIdOrKey}`

### Response Structure
The tool returns a JSON object with the structure:
```json
{
  "key": "WTR-12092",
  "fields": {
    "summary": "Issue title",
    "description": "Issue description",
    "status": { "name": "In Progress" },
    "assignee": { "displayName": "John Doe" },
    "priority": { "name": "High" }
  }
}
```

## Version History
- **v1.0** (2026-03-23): Initial release

## License
This skill is provided as-is for use with Claude Code.

## Support
For issues or questions:
- Check the troubleshooting section above
- Review Atlassian MCP server documentation
- Consult Claude Code documentation at https://github.com/anthropics/claude-code

## Related Skills
Consider creating complementary skills:
- Create Jira Issue
- Update Jira Issue
- Search Jira Issues
- Add Jira Comment
- Transition Jira Issue
