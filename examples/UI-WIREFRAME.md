# Example UI Wireframe: exploration game

This is a layout example, not a universal template. Match the final design to the Design Bible and playtests.

## Mobile portrait

```text
┌─────────────────────────────┐
│ HP ████████       240 coins │
│                             │
│       [World / gameplay]    │
│                             │
│   [optional objective hint] │
│                             │
│                             │
│ (movement area)    [Use]    │
│                    [Tool]   │
│                    [Jump]   │
│                             │
│ [Map] [Bag] [Quests]        │
└─────────────────────────────┘
```

## Desktop

```text
┌─────────────────────────────────────────────────────┐
│ HP ████████  Objective: Restore the beacon  240 C    │
│                                                     │
│                    [World view]                    │
│                                                     │
│                                                     │
│ [Map] [Inventory] [Quests]           [E] Interact  │
└─────────────────────────────────────────────────────┘
```

## Why this avoids a crowded hub
- Only essential information remains visible during play.
- Objective text is short and linked to the current task.
- Secondary panels open on demand.
- Prompts appear only near interactables.
- Desktop can spread out; mobile condenses without making all text tiny.
- The wireframe does not dictate final colors, shapes, typography, icons, or sound.

## Test cases
1. Can a new player identify health, objective, and main action?
2. Do touch controls avoid the movement zone and device safe areas?
3. Can supported gamepad/keyboard users navigate panels?
4. Are labels readable at the smallest expected viewport?
5. Does the HUD stay clear during combat and interactions?
