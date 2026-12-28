---
tags: ["assets", "recipe", "vfx"]
summary: "One sword cut. Two arcs do the work: a white-hot one that burns away over a 16-frame flipbook in 0.24 s and a dark red one 30 ms behind it that lingers. Both turn while they fade, so the cut has direction. Tilt turn[2] to match the swing."
---
# Effect · Sword Slash

One sword cut. Two arcs do the work: a white-hot one that burns away over a 16-frame flipbook in 0.24 s and a dark red one 30 ms behind it that lingers. Both turn while they fade, so the cut has direction. Tilt turn[2] to match the swing.

**Lifetime** 0.55 s · **Peak particles** 18 · **Layers** 6 · **Textures** 4

## Linked actions

[[Cue · Classic Swipe]]

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| main arc | card | 0 | 0.24 |
| after arc | card | 0.03 | 0.37 |
| thin edge | card | 0 | 0.18 |
| sparks | particles | 0.05 | 0.43 |
| light | light | 0 | 0.2 |
| sound | sound | 0 | 0 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.69% in the preview. The renderer counted 18 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/sword_slash.json`. The matching measurements are in `Assets/Reports/effect/sword_slash.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
