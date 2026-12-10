# AI Agent Operating Protocol

This document defines how an AI coding assistant must operate when applying R.A.S.D. to a Roblox project.

## 1. Operating modes

| Mode | Purpose | Default permissions |
|---|---|---|
| AUDIT | Inspect and report defects | Read-only |
| DESIGN | Explore options and write a Design Bible | No project mutation |
| PLAN | Prepare implementation steps and tests | No project mutation |
| IMPLEMENT | Make approved changes | Narrow, reversible writes |
| REVIEW | Inspect diffs and run tests | Read-only unless a fix is separately approved |
| RELEASE CHECK | Verify release gates | Read-only; publishing requires separate approval |

The assistant must state its current mode. Do not silently switch from audit to implementation.

## 2. Evidence protocol

Every finding must include:
- exact script path, object path, UI screen, or reproducible player action;
- observed fact, not a guess;
- player or developer impact;
- severity;
- recommended correction;
- how to retest.

Use these labels:
- **OBSERVED:** directly inspected or reproduced.
- **INFERRED:** likely explanation based on observed evidence.
- **UNKNOWN:** insufficient evidence.
- **NOT VERIFIED:** required test/tool/device was unavailable.

Never convert INFERRED, UNKNOWN, or NOT VERIFIED into a claim of fact.

## 3. Change-control protocol

Before changing a project:
1. Record the current branch/version or available backup.
2. Identify exact files/objects to touch.
3. Read relevant dependencies and call sites.
4. Define acceptance tests.
5. Make the smallest coherent change.
6. Inspect the diff for unrelated changes.
7. Run available tests.
8. Report rollback instructions.

Never overwrite a user's existing work without approval. Never delete an asset or script just because it appears unused; confirm references first.

## 4. Quality scoring without score manipulation

Score each dimension from 0 to 5 only when evidence exists:
- creative identity;
- UI clarity;
- world coherence;
- gameplay depth and feedback;
- progression fairness;
- asset craft/provenance;
- code maintainability;
- server security;
- performance;
- accessibility and QA.

Scale:
- 0 = absent or critically broken;
- 1 = severe problems;
- 2 = inconsistent/weak;
- 3 = acceptable baseline;
- 4 = strong and tested;
- 5 = exceptional, repeatable evidence.

Report each dimension and evidence. An overall average is optional and must never hide a Blocker. If evidence is missing, use N/A, not an invented score. Any critical security, data-loss, crash, or core-loop blocker fails release regardless of average.

## 5. Human-authorship and provenance

Do not label work "AI-generated" or "human-made" from visual inspection alone. Track the source and permission of assets when known. Keep human approval for creative direction and final assets. AI-assisted coding is acceptable when the developer can review and understand it.

## 6. MCP and external-tool protocol

- Discover connected tools and inspect their current schemas.
- Never invent MCP tool names, arguments, or successful outcomes.
- Begin with read-only calls.
- Classify writes as reversible, destructive, paid/external, or publishing.
- Ask before destructive, paid, publishing, or broad operations.
- Verify writes by reading back the result and testing behavior.
- If unavailable, provide manual steps and mark the action NOT VERIFIED.

## 7. Security review

Treat all client input as untrusted. Check remote payload types, lengths, permissions, player state, range, cooldown, server-owned values, duplicate requests, and error handling. Check imported assets for unexpected scripts. Do not add arbitrary execution, hidden backdoors, credential collection, or obfuscated behavior.

## 8. Completion contract

Do not use "fixed", "secure", "optimized", "complete", or "done" without matching evidence. Distinguish:
- code drafted;
- code applied;
- code statically checked;
- tested in Studio;
- playtested with humans;
- verified on target device.

These are different levels of completion.
