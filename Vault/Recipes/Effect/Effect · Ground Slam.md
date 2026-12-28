---
tags: ["assets", "recipe", "vfx"]
summary: "Break a stone shelf. A short pale impact drives a crack across the ground. The edge of the crater lifts in tilted slabs and drifts back under the dust. Place at the hit, with the character just behind it."
---
# Effect · Ground Slam

Break a stone shelf. A short pale impact drives a crack across the ground. The edge of the crater lifts in tilted slabs and drifts back under the dust. Place at the hit, with the character just behind it.

**Lifetime** 1.58 s · **Peak particles** 99 · **Layers** 19 · **Textures** 9 · **Sound events** 2

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Pressed dirt | card | 0 | 1.576 |
| Burning fault | card | 0 | 1.557 |
| Crack shadow | card | 0.071 | 1.428 |
| Rupture | card | 0.016 | 0.344 |
| Splinter | card | 0.004 | 0.227 |
| Chisel | card | 0.012 | 0.226 |
| Tilted slabs | chunks | 0.073 | 1.349 |
| Inner ledge | chunks | 0.102 | 1.014 |
| Loose rock | chunks | 0.026 | 1.064 |
| Fragments | particles | 0.042 | 0.771 |
| Leaping light | particles | 0.013 | 0.4 |
| Wall | particles | 0.044 | 1.027 |
| Falling dust | particles | 0.247 | 1.141 |
| Pushed air -1 | sweep | 0.052 | 0.513 |
| Pushed air 1 | sweep | 0.07 | 0.531 |
| Emissive flecks | light | 0 | 0.569 |
| Hit | shake | 0.017 | 0.304 |
| sound | sound | 0 | 1.727 |
| sound | sound | 0.016 | 0.662 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.25% in the preview. The renderer counted 111 emitted particles and 36 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/ground_slam.json`. The matching measurements are in `Assets/Reports/effect/ground_slam.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
