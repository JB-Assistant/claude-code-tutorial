#!/bin/bash
# pre-command.sh - Runs before each Claude Code command

# Example: Log commands for debugging
# echo "[$(date -Iseconds)] Running: $CLAUADE_CODE_COMMAND" >> .claude/command.log

# Example: Check for uncommitted changes before certain operations
# if [[ "$1" == *"deploy"* ]]; then
#     if [ -n "$(git status --short)" ]; then
#         echo "⚠️  Warning: You have uncommitted changes"
#         echo "   Consider committing before deploying"
#     fi
# fi

# Example: Auto-save before edits
# if [[ "$1" == *"edit"* ]] || [[ "$1" == *"create"* ]]; then
#     echo "💾 Auto-saving open files..."
# fi
