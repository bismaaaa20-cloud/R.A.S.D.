# Example algorithm: curated procedural layout

## Goal
Create variation without losing authored quality. The system selects from modules humans have created and reviewed. It does not invent arbitrary geometry without constraints.

## Module metadata
Tag each module with biome/theme, role, dimensions, pivot, allowed rotations, collision, path connectors, performance cost, minimum spacing, and review status.

## Pipeline
1. Load curated modules for the current zone.
2. Reject wrong theme, role, scale, connector, or review status.
3. Verify navigation and collision.
4. Reject placements that block objectives, safe spawns, sightlines, or critical paths.
5. Score remaining candidates.
6. Use a seeded random choice from the top valid candidates.
7. Save seed and chosen module IDs for reproduction.
8. Inspect generated results in Studio and manually curate exceptions.

## Example score
`score = 0.35 × themeFit + 0.25 × routeFit + 0.25 × gameplayPurpose + 0.15 × localNovelty`

Each factor is normalized to 0..1. These are tunable starting weights, not universal measurements.

## Hard rejection
Reject if a candidate blocks the only valid path, overlaps another module beyond allowed bounds, has mismatched connectors, places danger in a safe spawn, hides an essential objective/landmark, violates jump or visibility rules, exceeds local performance budget, or has not passed human asset review.

## Pseudocode
```text
function chooseModule(slot, candidates, seed):
    valid = []
    for candidate in candidates:
        if not candidate.reviewed: continue
        if not matchesTheme(candidate, slot): continue
        if not fitsConnectors(candidate, slot): continue
        if not preservesNavigation(candidate, slot): continue
        if not preservesSightlines(candidate, slot): continue
        if exceedsBudget(candidate, slot): continue
        valid.append({candidate, scoreCandidate(candidate, slot)})

    if valid is empty:
        return authoredFallbackFor(slot)

    sort valid by score descending
    return seededChoiceFromTop(valid, seed)
```

## Fallback
If no module fits, use a human-authored fallback or intentionally leave space. Never force a nonsensical placement.

## QA
Run the same seed twice; test many seeds; check connectivity, collision, traversal, sightlines, repeated clusters, and baseline-device performance.
