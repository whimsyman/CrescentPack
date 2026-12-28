---
tags: ["assets", "recipe", "vfx"]
summary: "The second jump sends two curved gusts out from beneath the feet. A crimped band rushes down through them as the avatar rises. Play once at the kick in world space."
---
# Effect · Air Jump

The second jump sends two curved gusts out from beneath the feet. A crimped band rushes down through them as the avatar rises. Play once at the kick in world space.

**Lifetime** 0.86 s · **Peak particles** 33 · **Layers** 13 · **Textures** 4 · **Sound events** 1

## Linked actions

[[Cue · Second Wind]]

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Release | sweep | 0 | 0.389 |
| Pressure | card | 0.024 | 0.356 |
| Wake -1 | sweep | 0.019 | 0.541 |
| Wing -1 | beam | 0.012 | 0.391 |
| Tuft -1 | particles | 0.017 | 0.455 |
| Wake 1 | sweep | 0.04 | 0.562 |
| Wing 1 | beam | 0.012 | 0.391 |
| Tuft 1 | particles | 0.017 | 0.455 |
| Follow -1 | sweep | 0.063 | 0.547 |
| Follow 1 | sweep | 0.097 | 0.581 |
| Lift | particles | 0.012 | 0.481 |
| Push | light | 0 | 0.384 |
| sound | sound | 0 | 0.433 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.24% in the preview. The renderer counted 33 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/air_jump.json`. The matching measurements are in `Assets/Reports/effect/air_jump.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
