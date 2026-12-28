---
tags: ["assets", "recipe", "vfx"]
summary: "A charged energy beam: 0.9 s of gathering, then a wide blast for 1.3 s. Particles fly inwards while a ball grows between the hands, everything goes quiet for 60 ms, then the beam reaches full length in 0.12 s. Three beams on top of each other (white core, colour, dark wide edge) make it look thick."
---
# Effect · Energy Beam

A charged energy beam: 0.9 s of gathering, then a wide blast for 1.3 s. Particles fly inwards while a ball grows between the hands, everything goes quiet for 60 ms, then the beam reaches full length in 0.12 s. Three beams on top of each other (white core, colour, dark wide edge) make it look thick.

**Lifetime** 3.35 s · **Peak particles** 34 · **Layers** 18 · **Textures** 7

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| gather | particles | 0 | 1.15 |
| ball | shape | 0.05 | 1 |
| ball glow | card | 0.05 | 1 |
| charge ring | card | 0.1 | 0.4 |
| charge ring | card | 0.36 | 0.66 |
| charge ring | card | 0.62 | 0.92 |
| dark edge | beam | 1 | 2.35 |
| colour | beam | 1 | 2.35 |
| core | beam | 1 | 2.3 |
| muzzle | card | 1 | 2.3 |
| rings along it | particles | 1.05 | 2.55 |
| hit burst | particles | 1.12 | 2.82 |
| hit smoke | particles | 1.15 | 3.35 |
| light | light | 0.1 | 1 |
| light | light | 1 | 2.3 |
| release frame | screen | 1 | 1.09 |
| shake | shake | 0.3 | 0.95 |
| shake | shake | 1 | 2.2 |
| sound | sound | 0 | 0 |
| sound | sound | 1 | 1 |

Inspect the brightest frame at normal camera distance. White coverage reaches 3.64% in the preview. The renderer counted 130 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/energy_beam.json`. The matching measurements are in `Assets/Reports/effect/energy_beam.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
