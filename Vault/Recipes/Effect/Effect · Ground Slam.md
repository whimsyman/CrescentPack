---
tags: ["assets", "recipe", "vfx"]
summary: "A fist or hammer hitting the ground. The first 0.1 s is one bright flash and a thrown ring; then dark dust, rocks and a cooling crack carry it for another 1.5 s. The dust has light 0, which is what gives the bright parts something to stand out from."
---
# Effect · Ground Slam

A fist or hammer hitting the ground. The first 0.1 s is one bright flash and a thrown ring; then dark dust, rocks and a cooling crack carry it for another 1.5 s. The dust has light 0, which is what gives the bright parts something to stand out from.

**Lifetime** 1.60 s · **Peak particles** 60 · **Layers** 12 · **Textures** 6

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| impact frame | screen | 0 | 0.07 |
| flash | card | 0 | 0.12 |
| shock ring | card | 0.02 | 0.47 |
| thin ring | card | 0.08 | 0.58 |
| ground crack | card | 0 | 1.6 |
| rocks thrown | chunks | 0 | 1.3 |
| rock ring | chunks | 0.03 | 1.53 |
| dust wall | particles | 0.03 | 1.33 |
| sparks | particles | 0 | 0.7 |
| light | light | 0 | 0.4 |
| shake | shake | 0 | 0.35 |
| sound | sound | 0 | 0 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.96% in the preview. The renderer counted 60 emitted particles and 28 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/ground_slam.json`. The matching measurements are in `Assets/Reports/effect/ground_slam.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
