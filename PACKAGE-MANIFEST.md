# Read Jira Skill Package

**Version**: 1.0.0
**Author**: abmaheshwari
**Created**: 2026-03-23
**Type**: Claude Code Skill

## Package Contents

This package contains all files needed to use and distribute the Read Jira skill for Claude Code.

### Files Included

| File | Size | Description |
|------|------|-------------|
| `read-jira.md` | 686 B | **Main skill file** - Copy this to your Claude skills directory |
| `README-read-jira.md` | 5.0 KB | **Documentation** - Comprehensive usage and setup guide |
| `read-jira.export.json` | 3.9 KB | **Export metadata** - Structured configuration and metadata |
| `INSTALL-read-jira.sh` | ~1.5 KB | **Installation script** - Automated installation helper |
| `PACKAGE-MANIFEST.md` | This file | **Package manifest** - Overview of all package files |

## Quick Start

### Installation

```bash
# Run the installation script
./INSTALL-read-jira.sh
```

Or manually:

```bash
# Copy skill to global directory
cp read-jira.md ~/.claude/skills/

# Or copy to project directory
cp read-jira.md ./.claude/skills/
```

### Configuration

Add to your Claude MCP configuration:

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

### Usage

```
/read-jira
```

## Prerequisites

- Claude Code
- Atlassian MCP Server (`@automize-sdk/atlassian-node-mcp`)
- Valid Jira API token
- Access to Jira instance

## Documentation

Full documentation is available in `README-read-jira.md`, including:
- Detailed setup instructions
- Configuration options
- Usage examples
- Troubleshooting guide
- Customization options

## Export Package

The `read-jira.export.json` file contains structured metadata including:
- Skill specifications
- Required dependencies
- Environment variables
- Configuration options
- Installation steps

This file can be used for:
- Skill registry/marketplace integration
- Automated deployment
- Dependency management
- Version control

## Sharing This Skill

To share this skill package:

1. **Zip the entire package**:
   ```bash
   zip -r read-jira-skill.zip read-jira.md README-read-jira.md read-jira.export.json INSTALL-read-jira.sh PACKAGE-MANIFEST.md
   ```

2. **Share via Git**:
   ```bash
   git add read-jira*
   git commit -m "Add read-jira skill package"
   git push
   ```

3. **Distribute individual files**:
   - Minimum: `read-jira.md` (the skill itself)
   - Recommended: Include `README-read-jira.md` for documentation

## Version History

- **v1.0.0** (2026-03-23): Initial release
  - Basic Jira issue reading functionality
  - Display key issue fields
  - Interactive prompting

## License

MIT License

## Support

For issues or questions:
- Check `README-read-jira.md` troubleshooting section
- Review Atlassian MCP documentation
- Visit https://github.com/anthropics/claude-code

---

**Ready to use!** Run `./INSTALL-read-jira.sh` to get started.
