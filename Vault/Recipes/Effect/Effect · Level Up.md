---
tags: ["assets", "recipe", "vfx"]
summary: "A level-up that everyone nearby should notice, 2 seconds. Ring, pillar, then falling confetti-like stars. It climbs while the sound climbs, and the brightest moment is at 0.27 s with the last note."
---
# Effect · Level Up

A level-up that everyone nearby should notice, 2 seconds. Ring, pillar, then falling confetti-like stars. It climbs while the sound climbs, and the brightest moment is at 0.27 s with the last note.

**Lifetime** 2.20 s · **Peak particles** 46 · **Layers** 9 · **Textures** 6

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| ground ring | card | 0 | 0.55 |
| rune | card | 0 | 1.8 |
| pillar | shape | 0.1 | 1 |
| rising light | particles | 0.05 | 1.45 |
| burst | card | 0.27 | 0.49 |
| stars | particles | 0.3 | 1.9 |
| back shade | card | 0.05 | 1.25 |
| light | light | 0 | 1.4 |
| sound | sound | 0 | 0 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.04% in the preview. The renderer counted 54 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/level_up.json`. The matching measurements are in `Assets/Reports/effect/level_up.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
