---
tags: ["assets", "recipe", "vfx"]
summary: "A five-stud danger zone. The outer line stays put as the amber fill reaches it at 1.36 seconds. Set the server's hit time and radius to match. The rising burst is the impact."
---
# Effect · Boss Target

A five-stud danger zone. The outer line stays put as the amber fill reaches it at 1.36 seconds. Set the server's hit time and radius to match. The rising burst is the impact.

**Lifetime** 1.96 s · **Peak particles** 115 · **Layers** 13 · **Textures** 4 · **Sound events** 2

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Danger zone | shape | 0 | 1.426 |
| Stay outside | sweep | 0 | 1.54 |
| Warning | card | 0 | 1.36 |
| Countdown | shape | 0 | 1.36 |
| Time left | sweep | 0 | 1.36 |
| Contact | sweep | 1.36 | 1.69 |
| Shock | card | 1.36 | 1.6 |
| Eruption | particles | 1.36 | 1.818 |
| Scoria | particles | 1.421 | 1.958 |
| Impact | light | 1.36 | 1.676 |
| Strike | shake | 1.36 | 1.59 |
| sound | sound | 0 | 1.533 |
| sound | sound | 1.36 | 1.899 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.47% in the preview. The renderer counted 115 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/boss_target.json`. The matching measurements are in `Assets/Reports/effect/boss_target.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
