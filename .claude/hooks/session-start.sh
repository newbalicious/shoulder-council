#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"

# Install Node.js dependencies if package.json exists
if [ -f "$PROJECT_DIR/package.json" ]; then
  echo "Installing Node.js dependencies..."
  cd "$PROJECT_DIR"
  npm install
fi

# Install Python dependencies if requirements.txt exists
if [ -f "$PROJECT_DIR/requirements.txt" ]; then
  echo "Installing Python dependencies..."
  pip install -r "$PROJECT_DIR/requirements.txt"
fi

# Install Python dependencies if pyproject.toml exists
if [ -f "$PROJECT_DIR/pyproject.toml" ]; then
  echo "Installing Python project dependencies..."
  cd "$PROJECT_DIR"
  pip install -e ".[dev]" 2>/dev/null || pip install -e . 2>/dev/null || true
fi

echo "Session start hook completed."
