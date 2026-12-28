---
tags: ["assets", "recipe", "vfx"]
summary: "A projectile in flight. A white-hot ball in a coloured shell, a flame trail that lives 0.35 s and dark smoke behind that. Everything uses follow or a trail, so in a game you attach it to the moving part; the preview moves it with move."
---
# Effect · Fireball

A projectile in flight. A white-hot ball in a coloured shell, a flame trail that lives 0.35 s and dark smoke behind that. Everything uses follow or a trail, so in a game you attach it to the moving part; the preview moves it with move.

**Lifetime** 1.90 s · **Peak particles** 59 · **Layers** 8 · **Textures** 6

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| core | shape | 0 | 1 |
| shell | card | 0 | 1 |
| halo | card | 0 | 1 |
| hot trail | trail | 0 | 1.28 |
| flames | particles | 0 | 1.45 |
| smoke | particles | 0.04 | 1.9 |
| sparks | particles | 0 | 1.6 |
| light | light | 0 | 1 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.04% in the preview. The renderer counted 124 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/fireball.json`. The matching measurements are in `Assets/Reports/effect/fireball.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
