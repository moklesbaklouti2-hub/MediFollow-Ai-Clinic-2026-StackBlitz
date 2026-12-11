# Agent skills for MediFollow AI

This repository uses the Skills CLI to add reusable instructions for Codex. The skills are installed at project scope, so they travel with this repository and are available when the project is opened in a compatible agent environment.

## Install in GitHub Codespaces

From the repository root, run:

```bash
bash scripts/install-agent-skills.sh
```

Requirements: Node.js 22.20 or newer and npm/npx.

## Included skills

| Skill | Purpose | Source |
|---|---|---|
| `vercel-react-best-practices` | React performance, rendering, data fetching and bundle-size practices | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) |
| `frontend-skill` | Frontend art direction, hierarchy, responsive visual design and interaction quality | [openai/skills](https://github.com/openai/skills) |
| `tdd` | Test-driven development using a red-green-refactor workflow | [mattpocock/skills](https://github.com/mattpocock/skills) |

## Verify

```bash
npx -y skills list -a codex
```

## Notes

- These are project-level agent instructions; they do not install skills into ChatGPT's internal system.
- The install script is intentionally manual. It does not run automatically on Codespaces creation and does not alter application runtime dependencies.
- Review each upstream skill's instructions and permissions before using it. Skills are executable-adjacent instructions for an AI agent, so treat third-party skill content as code you have not yet trusted.
- This initial setup targets MediFollow's React/TypeScript codebase. WA3I Studio and the KYBA C1 Blender/Unreal workflow should receive separate skill sets in their own project repositories.
