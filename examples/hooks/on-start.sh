#!/bin/bash
# on-start.sh - Runs when Claude Code starts in this project

echo "╔══════════════════════════════════════════════════════════╗"
echo "║  🚀 Starting development session                         ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# Show git status
echo "📁 Git Status:"
git status --short | head -20
if [ ${PIPESTATUS[0]} -eq 0 ] && [ -z "$(git status --short)" ]; then
    echo "   Working directory clean ✓"
fi
echo ""

# Show recent commits
echo "📜 Recent commits:"
git log --oneline -3
echo ""

# Check for outdated dependencies (optional, comment out if slow)
# echo "📦 Checking dependencies..."
# npm outdated 2>/dev/null | head -5 || echo "   (npm outdated unavailable)"
# echo ""

echo "💡 Quick commands:"
echo "   npm run dev     - Start dev server"
echo "   npm test        - Run tests"
echo "   npm run build   - Production build"
echo ""
