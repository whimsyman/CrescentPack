---
tags: ["assets", "recipe", "vfx"]
summary: "A small hit spark for normal attacks, over in 0.3 s because it plays constantly. One star, one ring and a few streaks, each a different size and speed. If it hides the character it is too big."
---
# Effect · Hit Impact

A small hit spark for normal attacks, over in 0.3 s because it plays constantly. One star, one ring and a few streaks, each a different size and speed. If it hides the character it is too big.

**Lifetime** 0.40 s · **Peak particles** 20 · **Layers** 8 · **Textures** 5

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| star | card | 0 | 0.1 |
| ring | card | 0.02 | 0.22 |
| dark burst | card | 0 | 0.2 |
| streaks | particles | 0 | 0.24 |
| bits | particles | 0 | 0.38 |
| light | light | 0 | 0.12 |
| shake | shake | 0 | 0.12 |
| sound | sound | 0 | 0 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.17% in the preview. The renderer counted 20 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/hit_impact.json`. The matching measurements are in `Assets/Reports/effect/hit_impact.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
