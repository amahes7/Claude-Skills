# Read Jira Issue

Ask the user for a Jira issue ID (e.g., WTR-12092), then fetch and display the issue details.

## Instructions

1. Use AskUserQuestion to prompt: "What is the Jira issue ID you want to read?"
2. Once you have the issue ID, use the mcp__atlassian-node-mcp__getJiraIssue tool with the issueIdOrKey parameter
3. Display the following information from the response:
   - **Issue Key**: fields.key or key
   - **Title**: fields.summary
   - **Description**: fields.description
   - **Status**: fields.status.name
   - **Assignee**: fields.assignee.displayName (if assigned)
   - **Priority**: fields.priority.name

Keep the output concise and focused on these key fields.
