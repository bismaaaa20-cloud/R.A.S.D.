# R.A.S.D. Quality Standard

Applies to concept, UI, world, models, textures, animation, audio, characters, NPCs, gameplay, progression, monetization, code, security, performance, accessibility, and testing.

## The central test
For every element ask:
1. What player need or design intention does this serve?
2. Does it fit the game's identity?
3. Is it readable and understandable?
4. Does it behave correctly?
5. Has it been tested in the actual game?
6. Is its performance/complexity cost justified?

If there is no clear purpose, remove or redesign it. Do not keep clutter because it looks impressive.

## Quality gates

Each gate must be **PASS**, **FAIL**, or **NOT VERIFIED**. Untested assumptions are not PASS.

| Gate | PASS condition | Blocking failure |
|---|---|---|
| Creative direction | Human-approved Design Bible and recognizable identity | No coherent premise/style |
| UI/UX | Readable, consistent, responsive, functional | Overlap, unclear controls, unusable mobile UI |
| World | Zones have purpose, route, landmark, interaction | Empty/unfinished/confusing areas |
| Assets | Consistent style, known source/permission, inspected content | Unreviewed asset or unknown script |
| Gameplay | Core loop works and communicates state | Broken combat, impossible quest, duplicate rewards |
| Progression | Goals/rewards understandable and balanced | Dead end, softlock, arbitrary grind |
| Luau/security | Server authority, validation, clear modules | Client can grant currency/items or bypass rules |
| Performance | Baseline device tested; bottlenecks addressed | Crash or severe frame-time/memory problem |
| Accessibility | Readable, sufficient contrast, usable inputs | Core action inaccessible on supported devices |
| QA/release | Reproducible tests and human sign-off | Critical features never playtested |

## Severity

- **Blocker:** exploit, data loss, crash, broken main loop, impossible progression, severe accessibility failure.
- **High:** core feature failure, confusing onboarding, unusable controls, major UI mismatch/performance regression.
- **Medium:** repetitive areas, weak feedback, inconsistent secondary UI, avoidable complexity.
- **Low:** minor polish issue with limited player impact.

## Asset/feature review

Check purpose, identity, silhouette/readability, context, craft, source/permission, performance, and verification. Record evidence rather than relying on subjective labels.

## Release rule

One critical blocker means **do not release**. High issues must be resolved or explicitly accepted by the project owner with documented reason and mitigation. A weighted score cannot cancel out a security or gameplay blocker.

## Required final report

- changed files/objects;
- features actually tested;
- PASS/FAIL/NOT VERIFIED per gate;
- remaining risks;
- asset-source and permission uncertainties;
- performance measurements and test devices, when available.

The human developer gives final creative approval.
