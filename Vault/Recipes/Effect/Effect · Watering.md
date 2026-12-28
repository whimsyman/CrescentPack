---
tags: ["assets", "recipe", "vfx"]
summary: "A narrow continuous stream with a bright glancing edge. The lip stops pouring at 0.77 s and the last water reaches the soil at 0.98 s. Place the bed at the origin."
---
# Effect · Watering

A narrow continuous stream with a bright glancing edge. The lip stops pouring at 0.77 s and the last water reaches the soil at 0.98 s. Place the bed at the origin.

**Lifetime** 1.66 s · **Peak particles** 30 · **Layers** 17 · **Textures** 8 · **Sound events** 1

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Blue edge | beam | 0 | 0.976 |
| Water | beam | 0.013 | 0.989 |
| Skylight | beam | 0.003 | 0.979 |
| Outer pour -1 | beam | 0.013 | 0.989 |
| Outer pour 1 | beam | 0.052 | 1.028 |
| Froth | particles | 0.189 | 1.314 |
| Wetted soil | card | 0.199 | 1.461 |
| Patter 1 | card | 0.209 | 0.599 |
| Patter 2 | card | 0.47 | 0.86 |
| Patter 3 | card | 0.731 | 1.121 |
| Spread | card | 0.3 | 1.02 |
| Drops | particles | 0.209 | 1.413 |
| Sun flicker | card | 0.44 | 0.819 |
| Dew | card | 0.896 | 1.213 |
| Fresh leaves | particles | 0.897 | 1.66 |
| Green bounce | light | 0.467 | 1.326 |
| sound | sound | 0 | 1.373 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.01% in the preview. The renderer counted 69 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/watering.json`. The matching measurements are in `Assets/Reports/effect/watering.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
