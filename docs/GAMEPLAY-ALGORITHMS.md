# Gameplay and Algorithm Quality

## Core loop
Write the loop in one sentence: **player action → immediate feedback → meaningful consequence → reward/progression → new decision.**

Example: discover a damaged signal station → search for a component → solve a traversal/logic challenge → repair the station with visible/audio feedback → unlock a route or clue. If the loop is only "collect, wait, collect", add meaningful decisions before adding currencies.

## Explicit state machines
Use explicit states for quests, bosses, doors, rounds, and equipment. Example: `Locked → Available → Active → Completed → Claimed`. Only allow valid transitions. A claimed quest cannot pay twice; a locked quest cannot receive progress. See [QuestStateMachine.lua](../examples/luau/QuestStateMachine.lua).

## Fair encounter selection
Define safe spawn regions, minimum escape distance, cap simultaneous threats, avoid identical patterns, and keep difficulty within human-approved bounds. Hard-reject candidates inside walls/hazards or obstructing critical routes.

Example normalized score:
`score = 0.35 × distanceSafety + 0.25 × visibility + 0.20 × routeBalance + 0.20 × encounterVariety`

Weights are starting parameters for testing, not universal facts. Reject invalid candidates before scoring.

## Curated procedural layout
Choose from modules that humans have already created and reviewed. Use explicit connector, path, collision, theme, landmark, and performance constraints. Save seeds and selected module IDs so bugs can be reproduced. See [procedural layout](../examples/algorithms/PROCEDURAL-LAYOUT.md).

## Progression
Example XP requirement:
`xpRequired(level) = base + step × (level - 1) + growth × (level - 1)^2`

Tune parameters with playtests. Measure time-to-reward, drop-off, clarity of next goal, and whether the player learns a skill. A formula must not disguise arbitrary grind.

## Bounded difficulty adaptation
Use reliable signals such as recent failures, completion time, damage, success rate, party size, and whether a mechanic has been taught. Avoid hidden sudden spikes and preserve competitive fairness. Example:
`pressure = clamp(base + challengeBias - assistForRepeatedFailures, minPressure, maxPressure)`

All terms must be configurable and tested across skill levels.

## Server authority
The server owns currency, rewards, inventory, equipment, damage, health, quests, cooldowns, round outcomes, progression, purchases, and paid entitlements. The client may request or predict, but never decides authoritative outcomes.

## Economy and reward rules
Define currency sources/sinks; make reward grants idempotent; test duplicate requests; avoid unclear odds or misleading messaging; evaluate new, returning, and highly active player paths.

## Remote validation pipeline
1. Validate type and payload size.
2. Check player state and permissions.
3. Check distance/region if relevant.
4. Enforce server-side rate limit.
5. Check server-owned inventory/currency/game state.
6. Apply exactly one authoritative state change.
7. Replicate the server result.
8. Log suspicious patterns without exposing secrets.

Reference: https://create.roblox.com/docs/scripting/security/client-server-boundary
