---
tags: ["assets", "recipe", "vfx"]
summary: "A fire explosion that turns to smoke. The flash is gone in 0.1 s; fire lives half a second and shrinks while its colour falls from white through orange to dark red; smoke starts inside the fire and is what remains. Colours that cool are the whole trick."
---
# Effect · Explosion

A fire explosion that turns to smoke. The flash is gone in 0.1 s; fire lives half a second and shrinks while its colour falls from white through orange to dark red; smoke starts inside the fire and is what remains. Colours that cool are the whole trick.

**Lifetime** 2.20 s · **Peak particles** 112 · **Layers** 13 · **Textures** 7

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| impact frame | screen | 0 | 0.08 |
| flash | card | 0 | 0.11 |
| ring | card | 0.02 | 0.42 |
| ground ring | card | 0.03 | 0.53 |
| fire | particles | 0 | 0.75 |
| smoke | particles | 0.06 | 1.96 |
| streaks | particles | 0 | 0.6 |
| embers | particles | 0.05 | 1.85 |
| debris | chunks | 0 | 1.6 |
| scorch | card | 0.05 | 2.15 |
| light | light | 0 | 0.7 |
| shake | shake | 0 | 0.6 |
| sound | sound | 0 | 0 |

Inspect the brightest frame at normal camera distance. White coverage reaches 1.18% in the preview. The renderer counted 112 emitted particles and 12 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/explosion.json`. The matching measurements are in `Assets/Reports/effect/explosion.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
