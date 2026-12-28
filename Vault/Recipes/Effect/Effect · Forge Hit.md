---
tags: ["assets", "recipe", "vfx"]
summary: "A glancing blow to hot iron. The left spray breaks into short filings, the right one burns on, then a wisp of scale drifts off. Keep the hit 1.19 studs above the floor."
---
# Effect · Forge Hit

A glancing blow to hot iron. The left spray breaks into short filings, the right one burns on, then a wisp of scale drifts off. Keep the hit 1.19 studs above the floor.

**Lifetime** 0.90 s · **Peak particles** 97 · **Layers** 11 · **Textures** 6 · **Sound events** 1

## Linked actions

[[Cue · Iron Bloom]]

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Contact | card | 0 | 0.174 |
| Warm flash | card | 0 | 0.355 |
| Hard metal | card | 0.013 | 0.154 |
| Shear -1 | particles | 0.003 | 0.279 |
| Shear 1 | particles | 0.003 | 0.484 |
| Crown | particles | 0.019 | 0.412 |
| Hot filings | particles | 0.082 | 0.699 |
| Iron flakes | chunks | 0.041 | 0.753 |
| Scale vapor | particles | 0.103 | 0.898 |
| Light on tool | light | 0 | 0.318 |
| sound | sound | 0 | 1.012 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.50% in the preview. The renderer counted 97 emitted particles and 5 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/forge_hit.json`. The matching measurements are in `Assets/Reports/effect/forge_hit.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
