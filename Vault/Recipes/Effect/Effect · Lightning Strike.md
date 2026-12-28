---
tags: ["assets", "recipe", "vfx"]
summary: "A bolt from the sky. Lightning is fast on, fast off, and it repeats: three bolts at 0, 60 and 130 ms, each a new shape, and the middle one is dim. A faint leader warns for 0.25 s first, so players can dodge it."
---
# Effect · Lightning Strike

A bolt from the sky. Lightning is fast on, fast off, and it repeats: three bolts at 0, 60 and 130 ms, each a new shape, and the middle one is dim. A faint leader warns for 0.25 s first, so players can dodge it.

**Lifetime** 1.50 s · **Peak particles** 41 · **Layers** 15 · **Textures** 11

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| warning | card | 0 | 0.42 |
| leader | card | 0.1 | 0.32 |
| bolt 1 | card | 0.35 | 0.44 |
| bolt 2 | card | 0.42 | 0.48 |
| bolt 3 | card | 0.48 | 0.64 |
| flash | card | 0.35 | 0.49 |
| ring | card | 0.36 | 0.81 |
| scorch | card | 0.35 | 1.5 |
| ground arcs | particles | 0.36 | 1.02 |
| sparks | particles | 0.35 | 0.95 |
| smoke | particles | 0.4 | 1.4 |
| rocks | chunks | 0.35 | 1.45 |
| light | light | 0.35 | 0.7 |
| impact frame | screen | 0.35 | 0.42 |
| shake | shake | 0.35 | 0.75 |

Inspect the brightest frame at normal camera distance. White coverage reaches 1.49% in the preview. The renderer counted 51 emitted particles and 9 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/lightning_strike.json`. The matching measurements are in `Assets/Reports/effect/lightning_strike.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
