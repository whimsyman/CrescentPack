---
tags: ["assets", "recipe", "vfx"]
summary: "A struck gold coin flips once, exposing the thin edge, and rises out of a small bronze shadow. Anchor to the pickup. Keep decorative glints off the gameplay reticle."
---
# Effect · Coin Collect

A struck gold coin flips once, exposing the thin edge, and rises out of a small bronze shadow. Anchor to the pickup. Keep decorative glints off the gameplay reticle.

**Lifetime** 0.67 s · **Peak particles** 21 · **Layers** 9 · **Textures** 3 · **Sound events** 1

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Contact | card | 0 | 0.539 |
| Struck rim | facet | 0 | 0.572 |
| Inlay | facet | 0 | 0.572 |
| Amber | card | 0.031 | 0.507 |
| Spark | card | 0.173 | 0.51 |
| Loose gleams | particles | 0.057 | 0.638 |
| Specks | particles | 0.087 | 0.674 |
| Lift | light | 0 | 0.471 |
| sound | sound | 0.006 | 0.569 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.28% in the preview. The renderer counted 21 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/coin_collect.json`. The matching measurements are in `Assets/Reports/effect/coin_collect.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
