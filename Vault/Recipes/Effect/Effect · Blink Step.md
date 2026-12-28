---
tags: ["assets", "recipe", "vfx"]
summary: "An eight-stud dash. Hide the avatar at 0.083 seconds, show it again at 0.24. Two strokes cross the gap and the second gate bursts open. Place at the starting feet and face along the dash."
---
# Effect · Blink Step

An eight-stud dash. Hide the avatar at 0.083 seconds, show it again at 0.24. Two strokes cross the gap and the second gate bursts open. Place at the starting feet and face along the dash.

**Lifetime** 0.69 s · **Peak particles** 55 · **Layers** 22 · **Textures** 6 · **Sound events** 2

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Threshold In | card | 0 | 0.519 |
| Pinch In | sweep | 0 | 0.346 |
| Slip In | card | 0 | 0.382 |
| Snap In | card | 0.062 | 0.302 |
| Pulse In | light | 0 | 0.493 |
| Threshold Out | card | 0.174 | 0.693 |
| Pinch Out | sweep | 0.174 | 0.52 |
| Slip Out | card | 0.174 | 0.556 |
| Snap Out | card | 0.236 | 0.476 |
| Pulse Out | light | 0.174 | 0.667 |
| Edge -1 | beam | 0.049 | 0.368 |
| Fold -1 | beam | 0.049 | 0.368 |
| Flick -1 | beam | 0.049 | 0.368 |
| Echo -1 | particles | 0.083 | 0.442 |
| Edge 1 | beam | 0.069 | 0.388 |
| Fold 1 | beam | 0.069 | 0.388 |
| Flick 1 | beam | 0.069 | 0.388 |
| Echo 1 | particles | 0.114 | 0.473 |
| Unfold | particles | 0.235 | 0.674 |
| Rush | screen | 0.048 | 0.272 |
| sound | sound | 0 | 0.4 |
| sound | sound | 0.171 | 0.708 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.25% in the preview. The renderer counted 57 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/blink_step.json`. The matching measurements are in `Assets/Reports/effect/blink_step.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
