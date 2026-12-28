---
tags: ["assets", "recipe", "vfx"]
summary: "A blue and violet gate closes around the traveler. Hide the body at 0.153 seconds. The column pinches to a line, shoots upward, and leaves a broken floor seal. Use a fixed origin at the feet."
---
# Effect · Teleport

A blue and violet gate closes around the traveler. Hide the body at 0.153 seconds. The column pinches to a line, shoots upward, and leaves a broken floor seal. Use a fixed origin at the feet.

**Lifetime** 1.06 s · **Peak particles** 78 · **Layers** 17 · **Textures** 8 · **Sound events** 1

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Iris | card | 0 | 0.806 |
| Waystone | card | 0 | 0.561 |
| Lip | sweep | 0.033 | 0.362 |
| Band -1 | sweep | 0.016 | 0.41 |
| Band 1 | sweep | 0.016 | 0.41 |
| Corona | beam | 0.053 | 0.479 |
| Prism | beam | 0.073 | 0.459 |
| Lift | shape | 0.096 | 0.367 |
| Side -1 | beam | 0.097 | 0.373 |
| Side 1 | beam | 0.114 | 0.39 |
| Seams | particles | 0.131 | 0.498 |
| Break | card | 0.274 | 0.473 |
| Release | sweep | 0.307 | 0.72 |
| Cinders | particles | 0.316 | 0.906 |
| Halo | card | 0.218 | 0.691 |
| Glow | light | 0.036 | 0.75 |
| sound | sound | 0 | 1.449 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.48% in the preview. The renderer counted 78 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/teleport.json`. The matching measurements are in `Assets/Reports/effect/teleport.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
