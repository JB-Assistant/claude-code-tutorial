# MCP Server Setup Guide

Model Context Protocol (MCP) servers extend Claude Code's capabilities by connecting to external tools and services.

## Table of Contents

1. [What is MCP?](#what-is-mcp)
2. [Installation](#installation)
3. [Recommended MCP Servers](#recommended-mcp-servers)
4. [Configuration](#configuration)
5. [Server-Specific Guides](#server-specific-guides)
6. [Troubleshooting](#troubleshooting)

---

## What is MCP?

MCP (Model Context Protocol) is a protocol that allows Claude Code to connect to external tools:

- **Browser automation** (Playwright)
- **Database access** (PostgreSQL, SQLite)
- **Development tools** (Chrome DevTools)
- **API integrations** (GitHub, Slack)

MCP servers run as separate processes and communicate with Claude Code via stdio or HTTP.

---

## Installation

### Global Configuration

Create or edit `~/.claude/mcp.json`:

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["@anthropics/mcp-playwright"]
    }
  }
}
```

### Project-Specific Configuration

Create `.claude/mcp.json` in your project:

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["-y", "@anthropics/mcp-playwright"]
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@anthropics/mcp-github"],
      "env": {
        "GITHUB_TOKEN": "${GITHUB_TOKEN}"
      }
    }
  }
}
```

### Environment Variables

Use `${VAR_NAME}` syntax for environment variables in config:

```json
{
  "mcpServers": {
    "postgresql": {
      "command": "npx",
      "args": ["@anthropics/mcp-postgresql"],
      "env": {
        "DATABASE_URL": "${DATABASE_URL}"
      }
    }
  }
}
```

---

## Recommended MCP Servers

### Tier 1: Essential

| Server | Package | Purpose |
|--------|---------|---------|
| **Playwright** | `@anthropics/mcp-playwright` | Browser automation, testing |
| **Chrome DevTools** | `@anthropics/mcp-chrome` | Debug web apps |

### Tier 2: Very Useful

| Server | Package | Purpose |
|--------|---------|---------|
| **PostgreSQL** | `@anthropics/mcp-postgresql` | Database queries |
| **GitHub** | `@anthropics/mcp-github` | PRs, issues, repos |
| **SQLite** | `@anthropics/mcp-sqlite` | Local database |

### Tier 3: Specialized

| Server | Package | Purpose |
|--------|---------|---------|
| **Slack** | `@anthropics/mcp-slack` | Send notifications |
| **Figma** | `@anthropics/mcp-figma` | Design access |
| **Stripe** | `@anthropics/mcp-stripe` | Payment operations |

---

## Configuration

### Basic Structure

```json
{
  "mcpServers": {
    "server-name": {
      "command": "executable",
      "args": ["arg1", "arg2"],
      "env": {
        "KEY": "value"
      },
      "cwd": "/path/to/working/dir"
    }
  }
}
```

### Fields Explained

| Field | Required | Description |
|-------|----------|-------------|
| `command` | Yes | Executable to run |
| `args` | No | Arguments for the command |
| `env` | No | Environment variables |
| `cwd` | No | Working directory |

---

## Server-Specific Guides

### Playwright MCP

**Installation**:

```bash
npm install -g @anthropics/mcp-playwright
```

**Configuration**:

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["@anthropics/mcp-playwright"]
    }
  }
}
```

**Usage**:

```
# Navigation
> Navigate to http://localhost:3000
> Navigate to https://example.com

# Screenshots
> Take a screenshot
> Take a full page screenshot
> Take a screenshot of the login form element

# Interactions
> Click the submit button
> Fill in the email field with "user@example.com"
> Type "password123" in the password field
> Select "Option 1" from the dropdown
> Check the terms checkbox

# Element inspection
> Get the HTML of the navbar
> Get the text content of the error message
> Get all links on the page
> Find elements with role "button"

# Page state
> Get the current URL
> Get the page title
> Get the page HTML
> Execute JavaScript: document.title

# Browser control
> Go back
> Refresh the page
> Wait for network to be idle
> Close the browser
```

**Example Workflow**:

```
> Navigate to http://localhost:3000/login
> Fill in the email field with "test@example.com"
> Fill in the password field with "password123"
> Click the login button
> Wait for navigation
> Take a screenshot
> The dashboard loaded successfully
```

### Chrome DevTools MCP

**Installation**:

```bash
npm install -g @anthropics/mcp-chrome
```

**Configuration**:

```json
{
  "mcpServers": {
    "chrome": {
      "command": "npx",
      "args": ["@anthropics/mcp-chrome"]
    }
  }
}
```

**Prerequisites**:

1. Install the Claude Code Chrome extension
2. Open Chrome DevTools (F12)
3. Click the Claude Code extension icon to connect

**Usage**:

```
# Console
> Get console logs
> Get console errors
> Clear console

# Network
> Get network requests
> Get failed requests
> Clear network log

# Elements
> Inspect the header element
> Get computed styles for the button
> Highlight all links on the page

# Performance
> Start performance profiling
> Stop performance profiling
> Get performance metrics
```

### PostgreSQL MCP

**Installation**:

```bash
npm install -g @anthropics/mcp-postgresql
```

**Configuration**:

```json
{
  "mcpServers": {
    "postgresql": {
      "command": "npx",
      "args": ["@anthropics/mcp-postgresql"],
      "env": {
        "DATABASE_URL": "postgresql://user:pass@localhost:5432/dbname"
      }
    }
  }
}
```

**Usage**:

```
# Queries
> Run SQL: SELECT * FROM users LIMIT 10
> Run SQL: SELECT COUNT(*) FROM orders WHERE status = 'pending'
> Run SQL: SELECT * FROM users WHERE email LIKE '%@example.com'

# Schema inspection
> Show tables
> Describe the users table
> Show indexes on orders table

# Data manipulation
> Run SQL: UPDATE users SET last_login = NOW() WHERE id = 123
> Run SQL: INSERT INTO logs (message) VALUES ('User logged in')
> Run SQL: DELETE FROM sessions WHERE expires_at < NOW()

# Migrations
> Show pending migrations
> Run migration 001_create_users
> Rollback last migration
```

### GitHub MCP

**Installation**:

```bash
npm install -g @anthropics/mcp-github
```

**Configuration**:

```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["@anthropics/mcp-github"],
      "env": {
        "GITHUB_TOKEN": "${GITHUB_TOKEN}"
      }
    }
  }
}
```

**Setup**:

1. Get a GitHub token at https://github.com/settings/tokens
2. Set it as `GITHUB_TOKEN` environment variable
3. Grant repo access for private repositories

**Usage**:

```
# Repository info
> Get repository info for owner/repo
> List branches
> List tags

# Pull Requests
> List open PRs
> Get PR #123 details
> Create a PR from feature-branch to main
> Review PR #123
> Merge PR #123

# Issues
> List open issues
> Get issue #456 details
> Create issue: "Bug in login flow"
> Close issue #456
> Add comment to issue #456

# Actions
> List recent workflow runs
> Get status of workflow run #789
> Trigger workflow deploy.yml
```

### SQLite MCP

**Installation**:

```bash
npm install -g @anthropics/mcp-sqlite
```

**Configuration**:

```json
{
  "mcpServers": {
    "sqlite": {
      "command": "npx",
      "args": ["@anthropics/mcp-sqlite", "./database.db"]
    }
  }
}
```

**Usage**:

```
> Run SQL: SELECT * FROM todos
> Run SQL: INSERT INTO todos (title) VALUES ('Learn MCP')
> Show tables
> Describe the todos table
```

---

## Troubleshooting

### Server Won't Start

**Check**:
1. Is the package installed? `npm list -g @anthropics/mcp-playwright`
2. Is the command correct? Try running it directly
3. Are environment variables set?

**Debug**:

```bash
# Test server directly
npx @anthropics/mcp-playwright

# Check for errors
npx @anthropics/mcp-playwright 2>&1
```

### Connection Issues

**Chrome DevTools**:
- Ensure extension is installed
- Check DevTools is open
- Try reconnecting the extension

**Database connections**:
- Verify connection string
- Check database is running
- Test connection manually

### Performance Issues

**Slow responses**:
- Some MCP servers are slow to start (cold start)
- Keep servers warm by using them regularly
- Consider using `-y` flag with npx to skip prompts

**Memory usage**:
- Each MCP server runs as separate process
- Close unused connections
- Restart Claude Code periodically

### Common Errors

| Error | Solution |
|-------|----------|
| `command not found` | Install the package globally or use npx |
| `ECONNREFUSED` | Check the server is running |
| `authentication failed` | Verify credentials/env vars |
| `timeout` | Increase timeout or check server health |

---

## Advanced Configuration

### Multiple Environments

```json
{
  "mcpServers": {
    "playwright": {
      "command": "npx",
      "args": ["@anthropics/mcp-playwright"]
    },
    "postgres-dev": {
      "command": "npx",
      "args": ["@anthropics/mcp-postgresql"],
      "env": {
        "DATABASE_URL": "${DEV_DATABASE_URL}"
      }
    },
    "postgres-prod": {
      "command": "npx",
      "args": ["@anthropics/mcp-postgresql"],
      "env": {
        "DATABASE_URL": "${PROD_DATABASE_URL}"
      }
    }
  }
}
```

### Custom MCP Servers

You can build custom MCP servers:

```typescript
// my-server.ts
import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';

const server = new Server({
  name: 'my-server',
  version: '1.0.0'
}, {
  capabilities: {
    tools: {}
  }
});

// Define tools
server.setRequestHandler('tools/list', async () => {
  return {
    tools: [{
      name: 'greet',
      description: 'Greet someone',
      inputSchema: {
        type: 'object',
        properties: {
          name: { type: 'string' }
        },
        required: ['name']
      }
    }]
  };
});

// Handle tool calls
server.setRequestHandler('tools/call', async (request) => {
  if (request.params.name === 'greet') {
    const name = request.params.arguments?.name;
    return {
      content: [{
        type: 'text',
        text: `Hello, ${name}!`
      }]
    };
  }
  throw new Error('Unknown tool');
});

// Start server
const transport = new StdioServerTransport();
await server.connect(transport);
```

---

## Security Considerations

1. **Token Storage**: Never commit tokens to version control
2. **Permissions**: Grant minimum required permissions
3. **Network**: Be careful with production database connections
4. **Secrets**: Use environment variables, not hardcoded values

---

## Resources

- [MCP Specification](https://modelcontextprotocol.io/)
- [Official MCP Servers](https://github.com/modelcontextprotocol/servers)
- [Anthropic MCP Docs](https://docs.anthropic.com/en/docs/claude-code/mcp)
