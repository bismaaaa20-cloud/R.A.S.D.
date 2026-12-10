# Human-Directed Workflow

## Principle
The human developer owns the game's creative decisions. AI is a tool, not the art director, game director, or final judge. This does not require every line of code to be typed manually; it requires the developer to understand, review, test, and accept the result.

## Division of responsibility

| Area | Human owns | AI may help with |
|---|---|---|
| Premise | Promise, audience, mood, boundaries | Compare options, flag contradictions |
| Mechanics | Player experience and rules | Draft state diagrams and edge cases |
| Visual identity | References, palette, silhouettes, materials | Audit consistency and list defects |
| Final assets | Create/curate, inspect, approve | Catalog, inspect metadata, optimize |
| UI | Hierarchy, navigation, interaction | Wireframe alternatives and usability audit |
| World | Landmarks, routes, narrative meaning | Detect repetition and route gaps |
| Luau | Approve architecture and understand behavior | Draft code/tests, debug, review |
| QA | Decide whether evidence is sufficient | Generate cases and summarize logs |
| Release | Accept final build and risks | Prepare checklist and notes |

## Phase A — Define intent
Write a Design Bible before major production: one-sentence promise, target player, core loop, signature mechanic, emotional tone, visual references chosen by a human, sound identity, zone structure, constraints, and what makes the game distinct.

Do not begin with "make a complete popular simulator". It contains no design direction.

## Phase B — Build a vertical slice
Create one small, complete, playable section: spawn/onboarding, one objective, one central interaction, one reward, one next goal, minimal HUD, and server-authoritative state change. Playtest before adding many zones, menus, cosmetics, or monetization.

## Phase C — Make/curate assets
Default: create assets manually in Studio or a human-controlled DCC tool (e.g. Blender), or curate a coherent licensed asset set. Review scale, pivot, material, collision, palette, and placement. Do not use raw generated assets as final content by default.

If the owner explicitly permits generated assets, a human must review style fit, geometry, readability, correctness, licensing, and performance. Permission to generate is not permission to skip review.

## Phase D — Engineer
Use small modules, clear data ownership, server-side validation, explicit state transitions, tests before expansion, useful logs, and no speculative abstractions.

## Phase E — Test with real players
Give first-time players a task without coaching. Observe hesitation, missed controls, misunderstandings, ability to explain the goal, drop-off points, interaction responsiveness, and reward comprehension. Do not defend the design during the test; record evidence and revise.

## Phase F — Preserve trust
Maintain an asset register with asset name/purpose, creator/source, license/permission, creation/acquisition date, modifications, reviewer, and where used. Never claim "100% handmade" without evidence.

## Human-directed quality test
A developer should be able to explain why an element exists, what player problem it solves, why it fits the game, what choices shaped it, how it was reviewed, and what evidence shows that it works.
