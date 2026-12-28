---
tags: ["assets", "recipe", "vfx"]
summary: "A fast shoulder-height impact. Four dark wedges, an orange silhouette and a thin white core resolve before the fragments slow. Use the target’s ground point minus the forward offset."
---
# Effect · Hit Impact

A fast shoulder-height impact. Four dark wedges, an orange silhouette and a thin white core resolve before the fragments slow. Use the target’s ground point minus the forward offset.

**Lifetime** 0.59 s · **Peak particles** 45 · **Layers** 11 · **Textures** 6 · **Sound events** 1

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Brush outline | card | 0 | 0.112 |
| Hot paint | card | 0.001 | 0.125 |
| Pinhole | card | 0.004 | 0.096 |
| Strike line | card | 0.004 | 0.142 |
| Raking left | particles | 0.008 | 0.401 |
| Backsplash | particles | 0.011 | 0.404 |
| Falling wedges | particles | 0.023 | 0.393 |
| Cinders | particles | 0.032 | 0.582 |
| Soft contact | light | 0 | 0.132 |
| Short knock | shake | 0 | 0.092 |
| sound | sound | 0 | 0.485 |

Inspect the brightest frame at normal camera distance. White coverage reaches 1.17% in the preview. The renderer counted 45 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/hit_impact.json`. The matching measurements are in `Assets/Reports/effect/hit_impact.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
