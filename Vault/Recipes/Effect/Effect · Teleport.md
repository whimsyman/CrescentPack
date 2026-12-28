---
tags: ["assets", "recipe", "vfx"]
summary: "Vanishing in 0.7 s. A column snaps thin instead of fading, because a shrinking width reads as leaving while a fade reads as a bug. Play it again at the arrival point, and hide the character at 0.12 s."
---
# Effect · Teleport

Vanishing in 0.7 s. A column snaps thin instead of fading, because a shrinking width reads as leaving while a fade reads as a bug. Play it again at the arrival point, and hide the character at 0.12 s.

**Lifetime** 1.05 s · **Peak particles** 56 · **Layers** 7 · **Textures** 5

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| column | shape | 0 | 0.34 |
| ground ring | card | 0 | 0.4 |
| release ring | card | 0.32 | 0.72 |
| slices | particles | 0.02 | 0.78 |
| dark wisps | particles | 0.05 | 1.05 |
| left behind | particles | 0.32 | 0.97 |
| light | light | 0 | 0.5 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.03% in the preview. The renderer counted 57 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/teleport.json`. The matching measurements are in `Assets/Reports/effect/teleport.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
