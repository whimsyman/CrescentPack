---
tags: ["assets", "recipe", "vfx"]
summary: "A pick splits a copper vein. Slate falls away first. Three amber facets lift and turn inside the dusty silhouette before the gold flecks settle."
---
# Effect · Ore Break

A pick splits a copper vein. Slate falls away first. Three amber facets lift and turn inside the dusty silhouette before the gold flecks settle.

**Lifetime** 0.90 s · **Peak particles** 66 · **Layers** 15 · **Textures** 7 · **Sound events** 2

## Linked actions

[[Cue · Split Slate]]

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Pressure | card | 0 | 0.897 |
| Peeled ore | card | 0 | 0.669 |
| Contact | card | 0 | 0.239 |
| Shatter | card | 0.018 | 0.205 |
| Nugget 1 | facet | 0.025 | 0.662 |
| Nugget 2 | facet | 0.048 | 0.882 |
| Nugget 3 | facet | 0.071 | 0.63 |
| Stone | chunks | 0.017 | 0.856 |
| Slate flakes | particles | 0.014 | 0.513 |
| Dust glints | particles | 0.019 | 0.383 |
| Flakes of gold | particles | 0.063 | 0.821 |
| Dust | particles | 0.035 | 0.751 |
| Gold bounce | light | 0 | 0.363 |
| sound | sound | 0 | 0.567 |
| sound | sound | 0.167 | 0.684 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.27% in the preview. The renderer counted 66 emitted particles and 8 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/ore_break.json`. The matching measurements are in `Assets/Reports/effect/ore_break.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
