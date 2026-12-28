---
tags: ["assets", "recipe", "vfx"]
summary: "A low landing puff expands along the ground and throws six pebbles. Use the feet as the origin."
---
# Effect · Dust Landing

A low landing puff expands along the ground and throws six pebbles. Use the feet as the origin.

**Lifetime** 1.12 s · **Peak particles** 18 · **Layers** 4 · **Textures** 3

## Linked actions

[[Cue · Soft Landing]] · [[Cue · Stone Place]]

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| shock | card | 0 | 0.42 |
| smoke | particles | 0.025 | 1.125 |
| fragments | chunks | 0.04 | 0.76 |
| dust | particles | 0.1 | 0.96 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.00% in the preview. The renderer counted 18 emitted particles and 6 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/dust_landing.json`. The matching measurements are in `Assets/Reports/effect/dust_landing.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
