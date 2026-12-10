# R.A.S.D. — Roblox Anti-Slop Development

**A human-directed quality framework and reusable AI developer skill for Roblox games.**

R.A.S.D. helps developers build, audit, and polish distinctive, coherent, readable, playable, secure, and tested Roblox experiences. It covers art direction, UI/UX, world-building, assets, animation, audio, gameplay, algorithms, Luau architecture, security, performance, and QA.

> **Core rule:** Human developers own the creative direction and final acceptance. AI may help with analysis, coding, debugging, documentation, and testing, but it does not make final creative decisions by default.

## What "AI slop" means here

"AI slop" is a **quality label**, not an authorship detector. It describes output that is generic, incoherent, repetitive, misleading, untested, or unfinished, regardless of whether a human or AI produced it. Never accuse an asset or developer of using AI based only on appearance.

## Start here

1. [Research review](docs/RESEARCH-REVIEW.md): developer reports, recurring failures, evidence, and limitations.
2. [Quality standard](docs/QUALITY-STANDARD.md): whole-game quality gates and definition of done.
3. [Human-directed workflow](docs/HUMAN-AUTHORING-WORKFLOW.md): keep creative ownership with the developer.
4. [AI Agent Operating Protocol](docs/AGENT-OPERATING-PROTOCOL.md): evidence, change control, scoring, MCP discipline, and completion rules.
5. [Cloud Setup Prompt](CLOUD-SETUP-PROMPT.md): ready-to-paste instructions for Claude Projects or another AI workspace.
6. Specialist guides: [UI/UX](docs/UI-UX.md), [world and assets](docs/WORLD-AND-ASSETS.md), [gameplay and algorithms](docs/GAMEPLAY-ALGORITHMS.md), [Luau and QA](docs/LUAU-AND-QA.md).
7. [SKILL.md](SKILL.md): reusable agent instructions.
8. [Examples](examples/): Design Bible, UI wireframe, procedural-layout algorithm, and Luau service patterns.

## Recommended Roblox language

- **Roblox runtime:** Luau. Roblox Studio uses Luau for game scripting. Use `--!strict` for new or maintained modules and annotate important data structures.
- **Project workflow:** Roblox Studio + Git. Rojo is useful for file-based development when it fits the team.
- **Editor:** Luau Language Server and a Luau linter/formatter.
- **Rust:** optional for a separate external tool only when there is a measured need. Rust does not replace Luau for Roblox gameplay scripts.

## Use as an AI skill

### Claude Code
Copy the repository contents into `.claude/skills/rasd-roblox/`, keeping `SKILL.md`, `docs/`, and `examples/` together. Then ask Claude Code to use the `rasd-roblox` skill.

### Claude.ai or another AI client
Upload the repository files or the skill document through the platform's supported custom-skill/project-instructions feature. For the easiest setup, start with [CLOUD-SETUP-PROMPT.md](CLOUD-SETUP-PROMPT.md) and attach the framework files. MCP servers such as ForgeGUI or Roblox Studio MCP must be connected separately.

## Non-negotiable rules

- Human developer owns premise, design intent, visual direction, and final creative approval.
- Final creative assets should be human-made or deliberately human-curated by default.
- Do not use unreviewed generated art, models, icons, animation, sounds, thumbnails, or narrative as finished content.
- Never claim human authorship, ownership, or asset rights without evidence.
- Never judge provenance from appearance alone.
- Never invent features or MCP capabilities.
- Inspect before editing; preserve working systems; ask before destructive, paid, publishing, or broad changes.
- Critical gameplay, security, data, or usability failures block release regardless of visual polish.
- Every quality claim needs evidence from a test, playtest, inspection, or measured profile.

## Contributing and license

See [CONTRIBUTING.md](CONTRIBUTING.md). This repository is released under the [MIT License](LICENSE).

## Search terms

Roblox anti AI slop, Roblox game quality standards, human-authored Roblox games, Roblox UI UX, Roblox world building, Luau architecture, Roblox game design checklist, Roblox Studio AI coding agent skill, ForgeGUI workflow, Roblox Studio MCP.
