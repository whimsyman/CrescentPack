---
tags: ["assets", "recipe", "sound"]
summary: "A melee hit that lands. Four jobs in four layers: a 5 ms click for the moment of contact, a dropping thump for weight, a mid crack so phones hear it, and a short debris tail. Nothing starts later than 20 ms."
---
# Sound · Heavy Hit

A melee hit that lands. Four jobs in four layers: a 5 ms click for the moment of contact, a dropping thump for weight, a mid crack so phones hear it, and a short debris tail. Nothing starts later than 20 ms.

**Duration** 0.47 s · **Takes** 4 · **Peak** -1.7 dBFS · **Format** Stereo WAV

## Rendered takes

| Take | Time (s) | Peak (dBFS) | RMS (dBFS) | Mono change (dB) | Onset (ms) | Seam ratio |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 0.471 | -1.7 | -14.905 | -0.045 | 0.091 | 0 |
| 2 | 0.467 | -1.7 | -14.568 | -0.047 | 0.045 | 0 |
| 3 | 0.475 | -1.7 | -14.055 | -0.057 | 0.045 | 0 |
| 4 | 0.471 | -1.7 | -14.692 | -0.043 | 0.091 | 0 |

## Layer timing

| Source | Material | Start (s) | Duration (s) | Gain |
| --- | --- | --- | --- | --- |
| noise |  | 0 | 0.03 | 0.8 |
| sine |  | 0 | 0.26 | 0.5 |
| noise |  | 0 | 0.13 | 1.2 |
| struck | wood | 0 | 0.16 | 0.7 |
| crackle |  | 0.03 | 0.28 | 0.45 |

The latest measured onset is 0.09 ms after the trigger. Compare it against the action in [[Timed actions]] and audition all takes at gameplay cadence.

## Files

Source recipe in the pack is `Assets/Recipes/sound/heavy_hit.json`. The matching measurements are in `Assets/Reports/sound/heavy_hit.json`.

[[Sound design]] · [[Sound recipes]] · [[Asset recipes]]
