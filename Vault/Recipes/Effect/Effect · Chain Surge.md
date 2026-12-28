---
tags: ["assets", "recipe", "vfx"]
summary: "A sequence of three electric connections jumps between contacts, with a small charge impact at each stop."
---
# Effect · Chain Surge

A sequence of three electric connections jumps between contacts, with a small charge impact at each stop.

**Lifetime** 1.03 s · **Peak particles** 27 · **Layers** 15 · **Textures** 4

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| ring | card | 0.024 | 0.254 |
| ring | card | 0.154 | 0.384 |
| ring | card | 0.284 | 0.514 |
| arc | beam | 0 | 0.24 |
| bolt | card | 0.03 | 0.31 |
| spark | particles | 0.06 | 0.77 |
| light | light | 0.06 | 0.26 |
| arc | beam | 0.13 | 0.37 |
| bolt | card | 0.16 | 0.44 |
| spark | particles | 0.19 | 0.9 |
| light | light | 0.19 | 0.39 |
| arc | beam | 0.26 | 0.5 |
| bolt | card | 0.29 | 0.57 |
| spark | particles | 0.32 | 1.03 |
| light | light | 0.32 | 0.52 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.16% in the preview. The renderer counted 27 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/chain_surge.json`. The matching measurements are in `Assets/Reports/effect/chain_surge.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
