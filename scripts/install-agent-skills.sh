#!/usr/bin/env bash
set -euo pipefail

if ! command -v node >/dev/null 2>&1; then
  echo "Node.js is required. Install Node.js 22.20 or newer, then rerun this script."
  exit 1
fi

node -e '
const [major, minor] = process.versions.node.split(".").map(Number);
if (major < 22 || (major === 22 && minor < 20)) {
  console.error("Node.js 22.20 or newer is required. Current version: " + process.version);
  process.exit(1);
}
'

if ! command -v npx >/dev/null 2>&1; then
  echo "npx is unavailable. Install a Node.js distribution that includes npm."
  exit 1
fi

echo "Installing verified project skills for Codex..."
npx -y skills add vercel-labs/agent-skills --skill vercel-react-best-practices -a codex -y
npx -y skills add openai/skills --skill frontend-skill -a codex -y
npx -y skills add mattpocock/skills --skill tdd -a codex -y

echo
echo "Installed skill list:"
npx -y skills list -a codex
