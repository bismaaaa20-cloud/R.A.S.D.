# World-Building, Assets, Animation, and Audio

## Every zone needs a reason to exist
For each zone define its purpose (tutorial, exploration, combat, hub, puzzle, story, resource gathering, transition), landmark, primary/optional/exit routes, interaction, environmental story evidence, pacing, and performance budget.

## Build from authored modules
Use handcrafted hero locations and landmarks, human-authored modular pieces for repeatable structures, and controlled variation in prop placement/material/lighting. Procedural placement is allowed only inside explicit constraints. Each module needs tags for theme, role, dimensions, pivot, connectors, collision, performance cost, and review status.

## Avoid empty repetition
Create a zone matrix before building:

| Zone | Silhouette | Palette/material | Gameplay role | Landmark | Signature interaction |
|---|---|---|---|---|---|
| Harbor | Tall crane + broken ship | Salt-worn wood, dark metal | Tutorial/trading | Beacon tower | Repair a winch |
| Cliff path | Narrow ridge + wind flags | Rock, dry grass | Traversal | Split stone arch | Choose a route |
| Old station | Long roof + signal lights | Rust, glass, faded paint | Puzzle | Clock tower | Restore signal |

Example only; create an identity appropriate to the actual game.

## Composition checks
- Establish a focal point from the player's approach.
- Guide critical routes with shape, light, contrast, and geometry.
- Preserve negative space where players must see threats/objectives.
- Vary height and silhouettes intentionally.
- Avoid repeated prop clusters and identical room layouts.
- Distinguish interactables from decoration.
- Keep decoration from blocking collision, traversal, camera, and objectives.
- Make spawn view show a useful landmark and first objective.

## Environmental storytelling
Use physical evidence: a damaged object whose damage has a cause, a tool beside the machine it belongs to, a blocked path with a visible cause, a light/sound guiding the player, or traces of previous activity. Details should support atmosphere, navigation, world logic, or gameplay. Random clutter is not storytelling.

## Asset policy
Default to human-made or deliberately human-curated final assets: models, textures, icons, characters, VFX, animation, music, sounds, voice, thumbnails, and important narrative. AI may assist with cataloging, inspection, documentation, testing, or optimization. Do not use raw generated output as finished content by default. If the owner explicitly allows generative assets, a human must review visual fit, geometry, readability, correctness, permissions, and performance.

For each imported asset record creator/source, URL, license/permission, included scripts, modifications, reviewer, approval date, and use location. Public Toolbox availability does not make embedded scripts safe. Inspect code before use.

## Asset craftsmanship
Check silhouette, proportions, player-relative scale, material consistency, palette, texture resolution, pivot, orientation, collision, naming, hierarchy, LOD/streaming, and visual meaning. An impressive model can still be wrong for the project.

## Animation, audio, and VFX
- Animation must communicate state, weight, or emotion; verify transitions, root motion, foot contact, hit response, and interruption.
- Audio must have a role: feedback, warning, ambience, identity, or narrative. Check volume, overlap, priority, distance falloff, loops, and mobile loudness.
- VFX must communicate cause, area, timing, and result. Avoid constant particles, bloom, camera shake, and full-screen flashes.
- Provide a visual alternative for critical audio cues where possible.
- Use licensed or original audio and preserve source records.

## Procedural-content rules
Use a curated, human-reviewed module library. Apply hard constraints first (navigation, safe spawn, objectives, collision, visibility, performance), then rank valid options by theme fit, route fit, gameplay purpose, and local novelty. Use reproducible seeds. If no valid module fits, use an authored fallback or leave intentional space; never force a bad placement.

See [procedural layout algorithm](../examples/algorithms/PROCEDURAL-LAYOUT.md).
