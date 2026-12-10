# Research Review: recurring failures behind "AI slop" in Roblox games

**Research snapshot:** 10 December 2026  
**Scope:** Public Roblox Developer Forum discussions, Roblox Creator Hub documentation, and Unity's 2026 Game Development Report. This is a synthesis of public reports, not a representative survey of all Roblox players.

## Executive finding

"AI slop" is often shorthand for visible quality failures: generic presentation, inconsistent art direction, confusing interaction, shallow or broken gameplay, unfinished spaces, and weak trust. The label does not prove how a game or asset was made. R.A.S.D. targets the failure patterns, not presumed authorship.

## Recurring developer/player complaints

### 1. Generic or inconsistent UI
A Roblox feedback discussion describes UI that is cluttered, hard to navigate, inconsistent between elements, overloaded with small text, and difficult to read. Another playtest thread reports overlapping components, unreadable menu backgrounds, badly sized text, and too many panels crammed into one hub.

**Correction:** define a compact visual language, information hierarchy, type/spacing scale, button states, and device behavior before coding. Remove controls that do not support a current player decision.

Sources:
- https://devforum.roblox.com/t/why-does-my-game-have-so-many-dislikes/4945798
- https://devforum.roblox.com/t/looking-for-play-testers-for-my-game/4675702
- https://create.roblox.com/docs/production/game-design/ui-ux-design

### 2. Weak onboarding and unclear objectives
A new-player feedback thread describes a forced camera view that was not useful, inconsistency between UI/map/characters/mechanics, unlabeled controls, a tutorial that told players to click without explaining the buttons, poor combat feedback, and players becoming lost after the tutorial.

**Correction:** teach each control when it becomes relevant. Show the goal, the next action, and the feedback for success. Test onboarding with someone who has never seen the game.

Source:
- https://devforum.roblox.com/t/feedback-on-improving-my-new-player-experience/4142662

### 3. Unfinished or incoherent world presentation
Feedback threads mention unfinished map areas, flat placeholder-like buildings, places with little to interact with, and long routes whose failure cost discourages continuing.

**Correction:** each zone needs a gameplay purpose, landmark, readable route, interaction, and reason to exist. Do not fill empty space with unrelated models.

Sources:
- https://devforum.roblox.com/t/why-are-people-disliking-my-game/4166818
- https://devforum.roblox.com/t/why-isn%E2%80%99t-anyone-playing-my-roblox-game-despite-it-being-well-made-is-it-impossible-without-robux-advertising/3874516

### 4. Broken mechanics outweigh decoration
Reports mention unreliable interactions, combat that does not register clearly, progression problems, menus that do not behave, and features that cannot be used. A polished thumbnail cannot compensate for a broken core loop.

**Correction:** test the core loop before expanding content. For every feature, test normal, failure, edge, respawn/rejoin, and multiplayer paths.

### 5. Identity and provenance concerns
A Roblox developer discussion about transparency distinguishes AI-generated game content from AI-assisted development, such as using AI for debugging, testing, planning, and feedback analysis while the creator authors scripts and assets.

**Correction:** document asset sources and the human review process. Never decide provenance from visual style alone.

Source:
- https://devforum.roblox.com/t/lack-of-transparency-around-ai-generated-content-in-roblox-experiences/4980598

## Broader development context

Unity's 2026 Game Development Report describes a Cint survey of 300 respondents collected in 2025. In that sample, 62% reported AI coding assistance, 44% writing/narrative design, 35% concept art/assets, 35% automated playtesting, and 28% code QA. 73% cited improved efficiency and 62% improved decision-making as benefits.

These figures describe that report's sample, not every game studio and not Roblox developers specifically. They suggest AI can be useful for repetitive technical support while developers retain creative direction.

Source: https://unity.com/resources/gaming-report

## Roblox technical principles that support the standard

- UI should prioritize information and maintain consistent visual language, conventions, and hierarchy.
- Adaptive UI should handle input fluidity, responsive layouts, dynamic sizing, and legibility.
- Performance should be designed in early and measured on a baseline low-end device.
- Client-sent data that can change server state must be validated and rate-limited on the server.
- Luau supports type checking, including `--!strict`.

Sources:
- https://create.roblox.com/docs/production/game-design/ui-ux-design
- https://create.roblox.com/docs/production/publishing/adaptive-design
- https://create.roblox.com/docs/performance-optimization/design
- https://create.roblox.com/docs/scripting/security/client-server-boundary
- https://create.roblox.com/docs/luau/type-checking

## Evidence limits

1. Developer Forum threads are individual reports, not a statistical measure of all Roblox games.
2. A reviewer may be wrong about AI authorship while still identifying a real usability problem.
3. The Unity survey covers a broader market and a separate sample; it is not Roblox-specific.
4. Human-made work can be low quality; AI-assisted work can be useful if the developer reviews, understands, and owns the result.
5. "AI slop" is too vague as a diagnosis. R.A.S.D. replaces it with observable defects and testable corrections.

## Priority order

1. Fix security, data integrity, crashes, and broken core mechanics.
2. Fix onboarding, objective clarity, and input controls.
3. Rebuild UI around information hierarchy and responsive design.
4. Give every zone purpose, landmark, route, and interaction.
5. Curate asset sources and enforce one coherent art direction.
6. Measure mobile performance and remove avoidable costs.
7. Require human review and evidence-backed QA before release.
