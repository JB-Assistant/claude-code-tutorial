# Examples Directory

This directory contains sample configurations and templates for Claude Code.

## Contents

### CLAUDE.md
A template for your project's main context file. Copy this to `.claude/CLAUDE.md` in your project root.

### skills/
Example custom skills that extend Claude Code's capabilities.

- **web-search/** - Search the web using Brave API
  - `skill.yaml` - Skill definition
  - `scripts/search.sh` - Basic search command
  - `scripts/research.sh` - Deep research command

### rules/
Modular instruction files for different aspects of your codebase.

- **typescript.yaml** - TypeScript coding standards
- **react.yaml** - React component best practices
- **testing.yaml** - Testing guidelines

### hooks/
Scripts that run on specific Claude Code events.

- **on-start.sh** - Runs when Claude Code starts (shows git status, recent commits)
- **pre-command.sh** - Runs before each command (for validation, logging)

## How to Use These Examples

### 1. Set up CLAUDE.md

```bash
cp CLAUDE.md /path/to/your/project/.claude/CLAUDE.md
# Edit with your project details
```

### 2. Add Skills

```bash
mkdir -p /path/to/your/project/.claude/skills
cp -r skills/web-search /path/to/your/project/.claude/skills/
# Customize the skill.yaml and scripts
```

### 3. Add Rules

```bash
mkdir -p /path/to/your/project/.claude/rules
cp rules/*.yaml /path/to/your/project/.claude/rules/
# Edit rules to match your conventions
```

### 4. Add Hooks

```bash
mkdir -p /path/to/your/project/.claude/hooks
cp hooks/*.sh /path/to/your/project/.claude/hooks/
chmod +x /path/to/your/project/.claude/hooks/*.sh
```

## Customizing Examples

### Skill Template

```yaml
name: my-skill
description: What this skill does
version: 1.0.0
author: Your Name

commands:
  command-name:
    description: What the command does
    args:
      - name: arg1
        description: Description of arg1
        required: true
    script: scripts/command.sh
```

### Rule Template

```yaml
name: rule-name
description: What these rules cover
version: 1.0.0
patterns:
  - "*.ext"
  - "**/pattern/**/*"

rules:
  - "Rule 1 description"
  - "Rule 2 description"

examples:
  good: |
    // Good code example
  bad: |
    // Bad code example
```

## Tips

1. **Start small**: Don't copy everything — add what you need
2. **Customize**: These are templates — adapt to your project
3. **Iterate**: Add rules and skills as patterns emerge
4. **Document**: Update examples as your conventions evolve
