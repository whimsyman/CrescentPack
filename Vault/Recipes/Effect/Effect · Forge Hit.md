---
tags: ["assets", "recipe", "vfx"]
summary: "A white hot contact glances off an anvil, sends sparks both ways and leaves a wisp of charcoal."
---
# Effect · Forge Hit

A white hot contact glances off an anvil, sends sparks both ways and leaves a wisp of charcoal.

**Lifetime** 1.19 s · **Peak particles** 26 · **Layers** 7 · **Textures** 4

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| star | card | 0 | 0.18 |
| ring | card | 0.025 | 0.345 |
| light | light | 0 | 0.19 |
| spark | particles | 0.023 | 0.733 |
| spark | particles | 0.023 | 0.733 |
| smoke | particles | 0.085 | 1.185 |
| fragments | chunks | 0.049 | 0.769 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.04% in the preview. The renderer counted 26 emitted particles and 4 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/forge_hit.json`. The matching measurements are in `Assets/Reports/effect/forge_hit.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
