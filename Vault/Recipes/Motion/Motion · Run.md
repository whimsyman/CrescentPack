---
tags: ["assets", "recipe", "animation"]
summary: "A run cycle, 0.6 s for two steps. The body is lowest just after a foot lands and highest between steps. Hips and chest turn against each other, arms swing opposite to the legs, and the foot leaves the ground behind the body. Match it to 16 studs a second with AdjustSpeed."
---
# Motion · Run

A run cycle, 0.6 s for two steps. The body is lowest just after a foot lands and highest between steps. Hips and chest turn against each other, arms swing opposite to the legs, and the foot leaves the ground behind the body. Match it to 16 studs a second with AdjustSpeed.

**Rig** R15 · **Duration** 0.60 s · **Sample rate** 30 fps · **Loop** Yes

## Pose review

Inspect LeftUpperLeg at the fastest turn. The largest sampled change is 56.5°. Peak speed occurs near 0.117 s. The preview rig reports 0.005 studs of floor penetration. Check contact again on the target avatar.

## Key times in seconds

0 · 0.075 · 0.15 · 0.225 · 0.3 · 0.375 · 0.45 · 0.525

## Sampled markers

| Marker | Authored (s) | Frame | Rendered (s) |
| --- | --- | --- | --- |
| Step | 0.02 | 1 | 0.033 |
| Step | 0.32 | 10 | 0.333 |

## Files

Source recipe in the pack is `Assets/Recipes/animation/run.json`. The matching measurements are in `Assets/Reports/animation/run.json`.

[[Rig animation]] · [[Motion recipes]] · [[Asset recipes]]
