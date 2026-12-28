---
tags: ["assets", "recipe", "vfx"]
summary: "A small splash at water level. Two waves outlive the spray, so a fishing float stays visible."
---
# Effect · Water Entry

A small splash at water level. Two waves outlive the spray, so a fishing float stays visible.

**Lifetime** 0.95 s · **Peak particles** 28 · **Layers** 4 · **Textures** 3

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| ring | card | 0 | 0.83 |
| ring | card | 0.13 | 0.95 |
| bubble | particles | 0.02 | 0.5 |
| streak | particles | 0.01 | 0.33 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.01% in the preview. The renderer counted 28 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/water_entry.json`. The matching measurements are in `Assets/Reports/effect/water_entry.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
