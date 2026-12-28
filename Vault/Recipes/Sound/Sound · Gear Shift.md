---
tags: ["assets", "recipe", "sound"]
summary: "Throttle release followed by fork contact, clutch clunk and the next gear catching. Trigger once when the ratio changes."
---
# Sound · Gear Shift

Throttle release followed by fork contact, clutch clunk and the next gear catching. Trigger once when the ratio changes.

**Duration** 0.42 s · **Takes** 3 · **Peak** -4.0 dBFS · **Format** Mono WAV

## Rendered takes

| Take | Time (s) | Peak (dBFS) | RMS (dBFS) | Mono change (dB) | Onset (ms) | Seam ratio |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 0.422 | -4 | -14.682 | 0 | 0.068 | 0 |
| 2 | 0.42 | -4 | -14.341 | -0 | 0.34 | 0 |
| 3 | 0.42 | -4 | -14.122 | -0 | 0.181 | 0 |

## Layer timing

| Source | Material | Start (s) | Duration (s) | Gain |
| --- | --- | --- | --- | --- |
| motor |  | 0 | 0.16 | 0.38 |
| struck | metal | 0.052 | 0.146 | 0.44 |
| noise |  | 0.046 | 0.051 | 0.6 |
| sine |  | 0.061 | 0.144 | 0.37 |
| motor |  | 0.117 | 0.173 | 0.41 |
| struck | wood | 0 | 0.183 | 0.741 |
| noise |  | 0.026 | 0.144 | 0.55 |

The latest measured onset is 0.34 ms after the trigger. Compare it against the action in [[Timed actions]] and audition all takes at gameplay cadence.

## Files

Source recipe in the pack is `Assets/Recipes/sound/gear_shift.json`. The matching measurements are in `Assets/Reports/sound/gear_shift.json`.

[[Sound design]] · [[Sound recipes]] · [[Asset recipes]]
