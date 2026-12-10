# UI/UX Standard for Roblox

## Design information before decoration
A UI element must answer a player question or enable an action. The interface should not be a pile of cards, badges, icons, currencies, and animated buttons.

### Information hierarchy
1. Immediate action/survival data: health, stamina, equipped tool, contextual prompt, timer when relevant.
2. Current objective: one clear next action, progress, short contextual hint.
3. Secondary navigation: inventory, map, quests, settings.
4. Optional systems: shop, collections, social, premium offers. These must not obscure core play.

Show only information relevant to the current activity. Contextual controls are usually better than displaying every possible button.

## Visual system
Write a style guide before implementation:
- color roles: background, surface, primary action, secondary action, warning, success, disabled;
- typography scale: title, section, body, caption;
- small repeatable spacing scale;
- corner, border, and elevation treatment;
- icon family and shape rules;
- button hierarchy and states;
- motion duration/easing and allowed use.

A gradient, glow, rounded card, or glass panel is not inherently bad. Using them everywhere without a purpose creates noise.

## Example exploration HUD
See [UI wireframe](../examples/UI-WIREFRAME.md). Example mobile structure:
- upper left: health/stamina when relevant;
- upper right: one compact currency count;
- center: clear world view; contextual prompt only near an interactable;
- lower left: movement-safe zone;
- lower right: a few context-aware actions;
- objective: one short line, collapsible after learning;
- secondary menus open on demand.

This is not a universal template. Genre and playtest evidence decide the final layout.

## Interaction requirements
Each control needs visible affordance, a label or recognizable icon, pressed/selected/disabled feedback, clear result, cancel/back behavior, repeat-tap protection, and focus/controller support where claimed. No dead buttons or placeholder labels.

## Responsiveness and readability
Use Scale and layout constraints deliberately. Consider `UIListLayout`, `UIPadding`, `UISizeConstraint`, `UIAspectRatioConstraint`, and automatic sizing. Test touch, keyboard/mouse, and gamepad where supported, portrait/landscape where supported, small viewports, long/localized labels, and user text scaling. Do not rely on color alone to communicate state.

## Motion and effects
Animate state changes, not every object. Avoid simultaneous attention grabs. Do not hide text or gameplay behind effects. Respect visual comfort and player settings.

## Usability test
Ask a first-time player to equip a tool and open a gate without explaining the UI. Record task completion, errors, and time-to-understanding. Fix the most repeated misunderstanding first.

## Official references
- https://create.roblox.com/docs/production/game-design/ui-ux-design
- https://create.roblox.com/docs/production/publishing/adaptive-design
