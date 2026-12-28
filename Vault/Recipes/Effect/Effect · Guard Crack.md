---
tags: ["assets", "recipe", "vfx"]
summary: "The shield silhouette expands for a beat before breaking into blue shards. Fragments drop as the ring fades."
---
# Effect · Guard Crack

The shield silhouette expands for a beat before breaking into blue shards. Fragments drop as the ring fades.

**Lifetime** 1.33 s · **Peak particles** 36 · **Layers** 5 · **Textures** 3

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| shape | shape | 0 | 0.35 |
| crack | card | 0.1 | 0.55 |
| shard | particles | 0.32 | 1.33 |
| shock | card | 0.35 | 0.79 |
| light | light | 0.31 | 0.66 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.03% in the preview. The renderer counted 36 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/guard_crack.json`. The matching measurements are in `Assets/Reports/effect/guard_crack.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
