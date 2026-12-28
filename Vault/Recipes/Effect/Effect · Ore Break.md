---
tags: ["assets", "recipe", "vfx"]
summary: "Small rock chips, a gemstone flash and slow gold flecks distinguish a valuable mining hit from a normal one."
---
# Effect · Ore Break

Small rock chips, a gemstone flash and slow gold flecks distinguish a valuable mining hit from a normal one.

**Lifetime** 1.25 s · **Peak particles** 24 · **Layers** 7 · **Textures** 4

## Linked actions

[[Cue · Split Slate]]

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| fragments | chunks | 0 | 0.72 |
| star | card | 0.02 | 0.2 |
| ring | card | 0.045 | 0.365 |
| light | light | 0.02 | 0.21 |
| shard | particles | 0.04 | 0.75 |
| smoke | particles | 0.07 | 1.17 |
| star | particles | 0.17 | 1.25 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.00% in the preview. The renderer counted 24 emitted particles and 10 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/ore_break.json`. The matching measurements are in `Assets/Reports/effect/ore_break.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
