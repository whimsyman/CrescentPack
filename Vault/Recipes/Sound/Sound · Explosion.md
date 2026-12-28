---
tags: ["assets", "recipe", "sound"]
summary: "A big explosion in 2 seconds: crack, boom, body, debris. The crack is over before the boom peaks. Debris is crackle that thins out, starting late, so the ear believes something broke."
---
# Sound · Explosion

A big explosion in 2 seconds: crack, boom, body, debris. The crack is over before the boom peaks. Debris is crackle that thins out, starting late, so the ear believes something broke.

**Duration** 1.99 s · **Takes** 3 · **Peak** -1.7 dBFS · **Format** Stereo WAV

## Rendered takes

| Take | Time (s) | Peak (dBFS) | RMS (dBFS) | Mono change (dB) | Onset (ms) | Seam ratio |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 1.993 | -1.7 | -10.988 | -0.6 | 0.023 | 0 |
| 2 | 1.985 | -1.7 | -11.276 | -0.541 | 0.023 | 0 |
| 3 | 1.96 | -1.7 | -10.997 | -0.583 | 0.023 | 0 |

## Layer timing

| Source | Material | Start (s) | Duration (s) | Gain |
| --- | --- | --- | --- | --- |
| noise |  | 0 | 0.06 | 1 |
| sine |  | 0 | 0.9 | 0.6 |
| noise |  | 0 | 1.4 | 0.9 |
| rumble |  | 0 | 2 | 0.7 |
| crackle |  | 0.18 | 1.3 | 0.8 |

The latest measured onset is 0.02 ms after the trigger. Compare it against the action in [[Timed actions]] and audition all takes at gameplay cadence.

## Files

Source recipe in the pack is `Assets/Recipes/sound/explosion.json`. The matching measurements are in `Assets/Reports/sound/explosion.json`.

[[Sound design]] · [[Sound recipes]] · [[Asset recipes]]
