---
tags: ["assets", "recipe", "vfx"]
summary: "A bubble shield that loops while it is up. The ball is a ForceField, which only shows at its rim, so the player sees out. Slow hexagon-like flecks and a turning ring keep it alive without covering the view."
---
# Effect · Shield

A bubble shield that loops while it is up. The ball is a ForceField, which only shows at its rim, so the player sees out. Slow hexagon-like flecks and a turning ring keep it alive without covering the view.

**Lifetime** 2.00 s · **Peak particles** 24 · **Layers** 7 · **Textures** 5

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| bubble | shape | 0 | 2 |
| rim | card | 0 | 2 |
| ground ring | card | 0 | 2 |
| rune ring | card | 0 | 2 |
| flecks | particles | 0 | 3 |
| motes | particles | 0 | 3.4 |
| light | light | 0 | 2 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.07% in the preview. The renderer counted 44 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/shield.json`. The matching measurements are in `Assets/Reports/effect/shield.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
