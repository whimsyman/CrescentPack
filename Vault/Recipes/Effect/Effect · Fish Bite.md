---
tags: ["assets", "recipe", "vfx"]
summary: "A small line tug. A quiet ripple draws inward, the float dips sharply and a white crescent follows it back up. Time the in-game dip at 0.37 seconds."
---
# Effect · Fish Bite

A small line tug. A quiet ripple draws inward, the float dips sharply and a white crescent follows it back up. Time the in-game dip at 0.37 seconds.

**Lifetime** 1.38 s · **Peak particles** 25 · **Layers** 13 · **Textures** 4 · **Sound events** 2

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| Surface | card | 0 | 1.377 |
| Quiet pull | sweep | 0 | 0.36 |
| Wobble | sweep | 0.107 | 0.435 |
| Waterline | card | 0.319 | 0.648 |
| First flick | particles | 0.333 | 0.664 |
| Ring from line | sweep | 0.327 | 1.009 |
| Float returns | sweep | 0.557 | 1.228 |
| Pulling foam | card | 0.544 | 1.012 |
| Pearls | particles | 0.448 | 1.051 |
| Flick | particles | 0.573 | 1.056 |
| Catchlight | card | 0.61 | 0.878 |
| sound | sound | 0.093 | 0.509 |
| sound | sound | 0.532 | 1.04 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.04% in the preview. The renderer counted 28 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/fish_bite.json`. The matching measurements are in `Assets/Reports/effect/fish_bite.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
