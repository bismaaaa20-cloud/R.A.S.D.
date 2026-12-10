# Luau Engineering, Performance, and QA

## Language recommendation
Use **Luau** for Roblox gameplay and engine integration. Roblox Studio uses Luau. Rust, Python, C#, and JavaScript do not replace Luau for in-experience scripts. Rust is optional for an external CLI/asset tool only when there is a measured need; do not add a second language layer without a clear reason.

## Example project layout

```text
src/
  ReplicatedStorage/
    Shared/Types.lua
    Shared/Constants.lua
  ServerScriptService/
    Services/PlayerDataService.server.lua
    Services/InventoryService.server.lua
    Services/QuestService.server.lua
    Services/RewardService.server.lua
    Services/CombatService.server.lua
  StarterPlayer/
    StarterPlayerScripts/
      Controllers/HUDController.client.lua
      Controllers/InputController.client.lua
  ServerStorage/
    ServerOnlyAssets/
```

Structure can vary. The rules are clear ownership, client/server separation, limited shared data, and no duplicated business logic.

## Luau rules
- Start new/maintained modules with `--!strict`.
- Type important data structures and function boundaries.
- Keep modules focused; separate configuration from behavior.
- Use descriptive names and explicit return values.
- Handle missing Instances and nil states.
- Disconnect unused event connections and remove player/session references on leave.
- Avoid expensive per-frame work when events or lower-frequency updates suffice.
- Log useful errors; never silently swallow them or expose secrets.

## Client/server security
Assume client arguments can be forged. Never trust client-reported currency, damage/hit results, inventory, reward completion, distance, cooldowns, arbitrary Instance references, or paths. Validate against server-owned state and enforce server-side rate limits.

Prefer narrow remotes like `RequestPurchase(productId)` over broad commands like `SetPlayerData(data)`. Never let a client request arbitrary property changes, deletion, module loading, or server code execution.

See [RewardService example](../examples/luau/RewardService.server.lua). It is instructional, not a complete economy or persistence system.

## Performance
- Choose a low-end baseline device and measure throughout development.
- Avoid unnecessary per-frame RunService work.
- Cache repeated lookups where sensible.
- Disconnect unused events and remove retained Player references.
- Prevent uncontrolled growth of tables and Instances.
- Keep ReplicatedStorage lean; use server-only storage for server-only content.
- Reuse meshes/textures when quality permits.
- Use suitable collision fidelity and streaming for large worlds.
- Defer nonessential assets until needed.
- Profile first; optimize measured bottlenecks.

Official guidance:
- https://create.roblox.com/docs/performance-optimization/design
- https://create.roblox.com/docs/performance-optimization/improve
- https://create.roblox.com/docs/studio/optimization/memory-usage

## QA test matrix

| Test | Expected result |
|---|---|
| First join | Clear spawn, goal, and controls |
| Tutorial skip/replay | No softlock; required controls are understandable |
| Normal objective | Progress and feedback are correct |
| Invalid remote | Server rejects without changing state |
| Remote spam | Rate limit blocks excess requests |
| Duplicate reward | No duplicate payout |
| Death/respawn | State restores/resets as designed |
| Rejoin | Persistent data loads correctly |
| Multiplayer | No cross-player state leakage |
| Touch/mobile | UI and controls are usable |
| Keyboard/gamepad | Supported actions work |
| Low graphics | Important information remains readable |
| Baseline device | No unacceptable memory/frame-time regression |

## Release checklist
- [ ] Core loop complete and tested.
- [ ] No known Blocker issues.
- [ ] First-time onboarding playtested.
- [ ] Important UI controls work on supported devices.
- [ ] Asset sources and permissions are recorded.
- [ ] Server validates important actions.
- [ ] Save/load and duplicate reward cases tested.
- [ ] Low-end performance reviewed.
- [ ] Debug-only systems are not exposed accidentally.
- [ ] Human owner approved creative direction and release.

## Bug report template
Build/version; device/input; reproduction steps; expected/actual behavior; frequency; evidence; severity; suspected system; fix; retest result.
