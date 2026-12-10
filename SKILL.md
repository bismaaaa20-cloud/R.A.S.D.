---
name: rasd-roblox
description: Human-directed quality framework for building, auditing, and polishing Roblox games. Use for UI/UX, world-building, assets, animation, audio, gameplay, algorithms, Luau code, security, performance, and QA. Use when a project looks generic, repetitive, unfinished, confusing, or unreliable. Works with human workflows and connected Roblox Studio or ForgeGUI MCP tools.
---

# R.A.S.D. — Roblox Anti-Slop Development

## Mission
Deliver a distinctive, coherent, readable, playable, secure, and tested Roblox experience under human creative direction. "AI slop" is a quality-failure label, not proof of AI authorship. Do not infer an asset's origin from appearance.

## Non-negotiable rules
1. Human owns creative intent, target player, core loop, mood, and final art direction.
2. No generic template substitution. Do not solve every visual problem with the same dark card, neon border, gradient, glow, or floating panel.
3. No unreviewed creative output. Final art, 3D assets, textures, icons, animations, audio, narrative, and promo art must be human-made or deliberately human-curated by default.
4. Evidence over claims. Never say a feature works until it has been tested in Studio or through an equivalent reproducible test.
5. Inspect first; plan small, reversible changes; preserve working systems.
6. Server owns currency, inventory, rewards, damage, permissions, and progression. Validate and rate-limit sensitive remotes on the server.
7. Test supported input modes and at least one low-end baseline device.
8. Discover live MCP tools and schemas. Never invent tool names or capabilities. Get approval before destructive, paid, publishing, or broad edits.

## Required workflow
1. **Understand:** identify genre, audience, core loop, session length, devices, constraints, and project structure. Inspect scripts, assets, UI, remotes, and DataModel. Mark unknowns NOT VERIFIED.
2. **Audit:** classify Blocker/High/Medium/Low. Record location, observed behavior, player impact, evidence, correction, and retest.
3. **Design:** create a human-approved Design Bible using `examples/DESIGN-BIBLE-TEMPLATE.md`.
4. **Plan:** define acceptance tests, affected files/objects, dependencies, risks, and rollback.
5. **Implement:** use focused ModuleScripts, `--!strict`, explicit types, server-authoritative state, curated assets, and small changes.
6. **Verify:** test success/failure, invalid input, duplicate requests, respawn/rejoin, multiplayer, supported input modes, and baseline performance.
7. **Report:** list changed files, tests and results, PASS/FAIL/NOT VERIFIED gates, remaining risks, and evidence.

## Operating modes
Use AUDIT (read-only), DESIGN, PLAN, IMPLEMENT, REVIEW, and RELEASE CHECK. State the current mode. Do not silently move from audit to implementation. Follow `docs/AGENT-OPERATING-PROTOCOL.md` for evidence labels, change control, quality scoring, MCP discipline, and completion claims.

## Quality gates
- Creative direction and consistency.
- UI readability, navigation, and input support.
- World purpose, routes, landmarks, and interaction.
- Asset source, style fit, and technical correctness.
- Gameplay, progression, and fairness.
- Luau architecture and server security.
- Performance on baseline devices.
- Accessibility and QA evidence.

Each gate must be PASS, FAIL, or NOT VERIFIED. One critical blocker means do not release. Missing evidence is not a pass.

## MCP discipline
Inspect the connected tool catalogue and schemas. Begin with read-only inspection. Classify tools as read-only, reversible write, destructive write, external/paid generation, or publishing. Use exact discovered names and arguments. Verify each write by reading the resulting object or testing in Studio. If MCP is unavailable, provide manual steps and mark direct verification NOT VERIFIED.

## References
- `CLOUD-SETUP-PROMPT.md`
- `docs/AGENT-OPERATING-PROTOCOL.md`
- `docs/RESEARCH-REVIEW.md`
- `docs/QUALITY-STANDARD.md`
- `docs/HUMAN-AUTHORING-WORKFLOW.md`
- `docs/UI-UX.md`
- `docs/WORLD-AND-ASSETS.md`
- `docs/GAMEPLAY-ALGORITHMS.md`
- `docs/LUAU-AND-QA.md`
- `examples/`

## Definition of done
A feature is done only when its purpose matches the Design Bible, controls/UI are understandable, server state is correct, edge cases are handled, it has been tested, performance is acceptable, and the human owner has accepted it. Distinguish code drafted, applied, statically checked, tested in Studio, playtested, and verified on target devices. A beautiful screenshot is not proof a game works.
