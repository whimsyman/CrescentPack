---
tags: ["assets", "recipe", "sound"]
summary: "Front corner collision with a hollow bumper, bent steel and scattered debris. Logically separate from vehicle damage."
---
# Sound · Crash Guardrail

Front corner collision with a hollow bumper, bent steel and scattered debris. Logically separate from vehicle damage.

**Duration** 0.69 s · **Takes** 4 · **Peak** -4.0 dBFS · **Format** Mono WAV

## Rendered takes

| Take | Time (s) | Peak (dBFS) | RMS (dBFS) | Mono change (dB) | Onset (ms) | Seam ratio |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 0.693 | -4 | -12.635 | 0 | 0.159 | 0 |
| 2 | 0.686 | -4 | -13.363 | 0 | 0.113 | 0 |
| 3 | 0.698 | -4 | -12.813 | 0 | 0.113 | 0 |
| 4 | 0.685 | -4 | -12.9 | 0 | 0.136 | 0 |

## Layer timing

| Source | Material | Start (s) | Duration (s) | Gain |
| --- | --- | --- | --- | --- |
| sine |  | 0 | 0.36 | 0.75 |
| struck | metal | 0 | 0.737 | 0.74 |
| scrape |  | 0.03 | 0.583 | 0.62 |
| crackle |  | 0.067 | 0.634 | 0.719 |
| struck | glass | 0.117 | 0.361 | 0.48 |

The latest measured onset is 0.16 ms after the trigger. Compare it against the action in [[Timed actions]] and audition all takes at gameplay cadence.

## Files

Source recipe in the pack is `Assets/Recipes/sound/crash_guardrail.json`. The matching measurements are in `Assets/Reports/sound/crash_guardrail.json`.

[[Sound design]] · [[Sound recipes]] · [[Asset recipes]]
