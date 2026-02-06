# Claude Code Tutorial

A comprehensive guide to mastering [Claude Code](https://claude.ai/code) — Anthropic's AI coding assistant.

## Table of Contents

1. [Introduction](#1-introduction)
2. [Installation & Setup](#2-installation--setup)
3. [Core Concepts](#3-core-concepts)
4. [Basic Usage](#4-basic-usage)
5. [Best Practices](#5-best-practices)
6. [Advanced Features](#6-advanced-features)
7. [Project Structure](#7-project-structure)
8. [Sample Workflows](#8-sample-workflows)
9. [Tips & Tricks](#9-tips--tricks)

---

## 1. Introduction

### What is Claude Code?

Claude Code is Anthropic's AI-powered coding assistant that operates as a command-line interface (CLI) tool. Unlike traditional code completion tools, Claude Code is **agentic** — it can understand complex tasks, execute multi-step operations, run bash commands, edit files, and even spawn subagents to work in parallel.

### How It Differs from Other AI Tools

| Feature | Claude Code | GitHub Copilot | ChatGPT |
|---------|-------------|----------------|---------|
| **Context** | Full project awareness | Limited to open files | No file system access |
| **Execution** | Can run commands, edit files | Suggestions only | No execution |
| **Agentic** | Yes — plans and executes | No | No |
| **Subagents** | Parallel execution contexts | N/A | N/A |
| **MCP Support** | Yes | Limited | No |

### Key Features

- **Agentic Coding**: Claude Code doesn't just suggest — it plans, executes, and iterates
- **Bash Commands**: Run shell commands directly from the chat interface
- **File Operations**: Read, create, and edit files with natural language
- **Subagents**: Spawn isolated contexts for parallel task execution
- **MCP Servers**: Connect to external tools like browsers, databases, and APIs

---

## 2. Installation & Setup

### Installing Claude Code CLI

```bash
# Install via npm
npm install -g @anthropics/claude-code

# Or use npx (no global install)
npx @anthropics/claude-code
```

### Authentication

```bash
# Start Claude Code — you'll be prompted to authenticate
claude

# Or authenticate directly
claude auth login
```

You'll need an Anthropic API key. Get one at [console.anthropic.com](https://console.anthropic.com/).

### Setting Up Your First Project

```bash
# Navigate to your project
cd my-project

# Start Claude Code
claude

# You'll see the Claude Code prompt:
# ╔════════════════════════════════════════════════════════════╗
# ║  Claude Code — Type "help" for commands                    ║
# ╚════════════════════════════════════════════════════════════╝
# >
```

### Configuration

Claude Code stores configuration in `~/.claude/`:

```
~/.claude/
├── settings.json      # Global settings
├── credentials.json   # Auth tokens (encrypted)
└── cache/             # Local cache
```

---

## 3. Core Concepts

### Skills

Skills are reusable knowledge modules and slash commands that extend Claude Code's capabilities.

```
.claude/skills/
├── web-search/
│   ├── skill.yaml       # Skill metadata
│   └── scripts/
│       └── search.sh    # Implementation
├── git/
│   └── ...
└── custom/
    └── ...
```

**Example Skill (`web-search/skill.yaml`)**:

```yaml
name: web-search
description: Search the web using Brave API
commands:
  search:
    description: Search for information
    args:
      - query
      - count
    script: scripts/search.sh
```

### Subagents

Subagents are isolated execution contexts that can work in parallel. They're perfect for:

- **Parallel tasks**: Running multiple checks simultaneously
- **Feature work**: Isolating complex features from main context
- **Safety**: Containing risky operations

```bash
# Main agent spawns subagents
main> @researcher research "Next.js 15 features"
main> @tester write tests for auth module
main> @reviewer review the PR

# Subagents report back when done
```

### Memory (CLAUDE.md)

CLAUDE.md is persistent context that Claude Code reads on every session. Keep it under 150 lines for optimal performance.

**Purpose**:
- Project overview
- Architecture decisions
- Coding standards
- Common commands

See [examples/CLAUDE.md](examples/CLAUDE.md) for a template.

### Rules

Rules are modular instructions stored in `.claude/rules/`. They're loaded dynamically based on context.

```
.claude/rules/
├── typescript.yaml     # TypeScript-specific rules
├── react.yaml          # React conventions
├── testing.yaml        # Testing guidelines
└── security.yaml       # Security rules
```

**Example Rule**:

```yaml
name: typescript
patterns:
  - "*.ts"
  - "*.tsx"
rules:
  - "Use strict TypeScript mode"
  - "Prefer interface over type for objects"
  - "Use functional components with hooks"
```

### Hooks

Hooks are scripts that run on specific events:

```
.claude/hooks/
├── pre-command.sh      # Before each command
├── post-command.sh     # After each command
├── on-start.sh         # When Claude Code starts
└── on-exit.sh          # When Claude Code exits
```

**Example Hook (`on-start.sh`)**:

```bash
#!/bin/bash
echo "Loading project context..."
git status --short
```

### MCP Servers

Model Context Protocol (MCP) servers connect Claude Code to external tools:

- **Playwright MCP**: Browser automation
- **Chrome DevTools MCP**: Debug web apps
- **PostgreSQL MCP**: Database operations
- **GitHub MCP**: PR and issue management

See [mcp-guide.md](mcp-guide.md) for detailed setup.

---

## 4. Basic Usage

### Starting Claude Code

```bash
# Start in current directory
claude

# Start with specific working directory
claude /path/to/project

# Start with a task
claude --task "Refactor the auth module"
```

### Natural Language Commands

```
> Find all TODO comments in the codebase
> Explain what this function does
> Refactor this to use async/await
> Create a React component for a user profile
> Run the tests and tell me what failed
```

### File Operations

```
# Read files
> Read src/components/Button.tsx

# Create files
> Create a new file at src/utils/api.ts with a fetch wrapper

# Edit files
> Edit src/App.tsx to add a new route

# Multi-file operations
> Update all components to use the new theme
```

### Bash Command Execution

```
# Run commands directly
> Run npm install
> Execute ls -la
> Run git status

# Chain commands
> Run npm test && npm run build

# Use command output
> Run find . -name "*.test.ts" and list them
```

### Git Operations

```
# Git commands work naturally
> Commit these changes with message "Add auth middleware"
> Create a new branch called feature/user-profiles
> Show me the git log for the last 5 commits
> Push to origin main
```

---

## 5. Best Practices

### Keep CLAUDE.md Under 150 Lines

```markdown
# My Project

## Overview
Brief description of the project.

## Architecture
- Frontend: Next.js 14 + TypeScript
- Backend: Node.js + Express
- Database: PostgreSQL

## Commands
- `npm run dev` — Start development server
- `npm test` — Run tests
- `npm run build` — Production build

## Conventions
- Use TypeScript strict mode
- Max 300 lines per file
- Conventional commits
```

### Use Commands for Workflows

Instead of creating subagents for simple workflows, use slash commands:

```yaml
# .claude/skills/dev/skill.yaml
commands:
  setup:
    description: Set up development environment
    script: scripts/setup.sh
  
  test:
    description: Run all tests
    script: scripts/test.sh
  
  deploy:
    description: Deploy to production
    script: scripts/deploy.sh
```

### Feature-Specific Subagents with Skills

For complex features, spawn a subagent with a dedicated skill:

```bash
main> @auth-feature implement OAuth2 login with Google
```

The `auth-feature` subagent has:
- Isolated context
- OAuth2 skill loaded
- No risk of polluting main context

### Progressive Disclosure Pattern

Don't overwhelm Claude Code with everything at once:

1. **Start minimal**: Basic CLAUDE.md with overview
2. **Add rules**: Create rules as needs arise
3. **Extract skills**: Move repeated workflows to skills
4. **Spawn subagents**: For truly parallel work

---

## 6. Advanced Features

### Creating Custom Skills

**Directory Structure**:

```
.claude/skills/my-skill/
├── skill.yaml          # Metadata
├── README.md           # Documentation
└── scripts/
    ├── setup.sh
    ├── run.sh
    └── utils.sh
```

**skill.yaml**:

```yaml
name: my-skill
description: What this skill does
version: 1.0.0
author: Your Name

commands:
  run:
    description: Main command
    args:
      - name: target
        description: Target to process
        required: true
    script: scripts/run.sh

  status:
    description: Check status
    script: scripts/status.sh
```

### Setting Up Subagents

Spawn subagents for parallel execution:

```
# Main agent
main> @backend create API endpoints for users
main> @frontend build the user dashboard
main> @tester write integration tests

# Wait for all to complete
main> @backend @frontend @tester report status
```

Subagents can spawn their own subagents for nested parallelism.

### Using MCP Servers

**Playwright MCP Example**:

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

Usage:

```
> Navigate to http://localhost:3000
> Take a screenshot of the login page
> Click the submit button
> Get the page HTML
```

See [mcp-guide.md](mcp-guide.md) for full setup instructions.

### Working with Large Mono-repos

For large codebases:

1. **Use `.claudeignore`**:

```
# .claudeignore
node_modules/
*.log
.dist/
build/
coverage/
```

2. **Create focus rules**:

```yaml
# .claude/rules/focus.yaml
name: focus
when:
  - "working on frontend"
patterns:
  - "apps/web/**/*"
  - "packages/ui/**/*"
exclude:
  - "apps/backend/**/*"
```

3. **Spawn subagents per module**:

```
main> @web-team refactor the checkout flow
main> @api-team optimize the payment endpoints
```

### Chrome Extension for Visual Debugging

The Claude Code Chrome extension allows visual debugging:

1. Install from Chrome Web Store
2. Click the extension icon to attach the current tab
3. Use natural language to interact:

```
> Click the login button
> Fill in the email field with "test@example.com"
> Scroll down and take a screenshot
> Extract all links from this page
```

---

## 7. Project Structure

### Complete .claude/ Directory Layout

```
project-root/
├── .claude/
│   ├── CLAUDE.md           # Main project context
│   ├── settings.json       # Project-specific settings
│   │
│   ├── skills/             # Custom skills
│   │   ├── web-search/
│   │   ├── git-helpers/
│   │   └── deploy/
│   │
│   ├── rules/              # Modular instructions
│   │   ├── typescript.yaml
│   │   ├── react.yaml
│   │   └── testing.yaml
│   │
│   └── hooks/              # Event scripts
│       ├── on-start.sh
│       └── pre-commit.sh
│
├── src/                    # Source code
├── tests/                  # Test files
└── package.json
```

### CLAUDE.md Location and Format

**Location**: `.claude/CLAUDE.md` (or project root for simple projects)

**Format**:

```markdown
# Project Name

## Overview
One-paragraph description.

## Tech Stack
- Framework: Next.js 14
- Language: TypeScript
- Styling: Tailwind CSS

## Architecture
```
src/
├── app/           # Next.js app router
├── components/    # React components
├── lib/           # Utilities
└── types/         # TypeScript types
```

## Development
```bash
npm run dev      # Start dev server
npm test         # Run tests
npm run lint     # Check linting
```

## Conventions
- Use `function` declarations for components
- Props interfaces named `ComponentNameProps`
- Tests colocated with components
```

### Skills Directory Layout

```
.claude/skills/
├── skill-name/
│   ├── skill.yaml      # Required: metadata
│   ├── README.md       # Optional: documentation
│   └── scripts/        # Optional: implementations
│       ├── command1.sh
│       └── command2.sh
```

### Rules Organization

Organize rules by concern:

```
.claude/rules/
├── languages/          # Language-specific
│   ├── typescript.yaml
│   ├── python.yaml
│   └── rust.yaml
├── frameworks/         # Framework-specific
│   ├── react.yaml
│   ├── nextjs.yaml
│   └── django.yaml
├── domain/             # Domain-specific
│   ├── security.yaml
│   ├── testing.yaml
│   └── accessibility.yaml
└── team/               # Team conventions
    ├── code-style.yaml
    └── review-checklist.yaml
```

---

## 8. Sample Workflows

See [workflows.md](workflows.md) for detailed workflow patterns.

### Web Development Workflow

```
1. > Create a new Next.js page at app/dashboard/page.tsx
2. > Add a UserProfile component with name, email, avatar
3. > Create the API route at app/api/user/route.ts
4. > Connect the component to the API
5. > Add loading and error states
6. > Run the dev server and test
7. > Commit with message "Add user dashboard"
```

### Debugging with Playwright MCP

```
1. > Start the dev server
2. > Navigate to http://localhost:3000
3. > Take a screenshot — the layout looks broken
4. > Inspect the navbar element
5. > The CSS class is wrong — fix it
6. > Refresh and screenshot again
7. > Looks good, commit the fix
```

### Code Review Process

```
1. > @reviewer review PR #123
2. Reviewer analyzes changes
3. Reviewer comments on issues
4. > Fix the issues reviewer found
5. > @reviewer verify fixes
6. > Merge the PR
```

### Refactoring Large Codebases

```
1. > @analyzer find all usages of oldAuth function
2. > @refactorer create new auth module
3. > @migrator update imports in app/
4. > @migrator update imports in lib/
5. > @tester verify all tests pass
6. > Remove oldAuth function
7. > Commit "Migrate to new auth system"
```

---

## 9. Tips & Tricks

### Cost Management

- **Use subagents strategically**: They're not free, but cheaper than context overflow
- **Keep CLAUDE.md concise**: Longer context = more tokens
- **Batch operations**: One multi-file edit vs. many single edits
- **Use rules for repeated instructions**: Instead of repeating in chat

### Context Window Optimization

```
# ❌ Bad: Wastes context
cat file1.ts
cat file2.ts
cat file3.ts
Explain these files

# ✅ Good: Direct and efficient
Explain the purpose of src/utils/auth.ts, src/utils/api.ts, and src/middleware/auth.ts
```

### When to Use Subagents vs Inline

| Use Subagents | Use Inline |
|---------------|------------|
| Parallel tasks | Sequential tasks |
| Isolated experiments | Quick fixes |
| Complex feature work | Single file edits |
| Risky operations | Safe, routine changes |
| Long-running processes | Immediate feedback needed |

### MCP Server Recommendations

| Server | Use Case | Priority |
|--------|----------|----------|
| Playwright | Web testing, scraping | ⭐⭐⭐⭐⭐ |
| Chrome DevTools | Frontend debugging | ⭐⭐⭐⭐⭐ |
| PostgreSQL | Database operations | ⭐⭐⭐⭐ |
| GitHub | PR/issue management | ⭐⭐⭐⭐ |
| Figma | Design handoff | ⭐⭐⭐ |
| Slack | Team notifications | ⭐⭐⭐ |

### Quick Commands Reference

```
# File operations
read <path>              # Read file
edit <path>              # Edit file
create <path>            # Create file
search <query>           # Search codebase

# Execution
run <command>            # Run bash command
git <command>            # Git operations

# Context
help                     # Show help
memory                   # Show CLAUDE.md
rules                    # Show active rules

# Subagents
@<name> <task>           # Spawn subagent
status                   # Check subagent status
```

---

## Resources

- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code)
- [MCP Servers](https://github.com/modelcontextprotocol/servers)
- [Anthropic Console](https://console.anthropic.com/)

## Contributing

Feel free to submit PRs to improve this tutorial!

## License

MIT
