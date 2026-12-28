---
tags: ["assets", "recipe", "sound"]
summary: "Steel pick on a hard vein of ore. The rock takes the first hit and a thin metallic rebound survives the breaking stone."
---
# Sound · Pickaxe Ore

Steel pick on a hard vein of ore. The rock takes the first hit and a thin metallic rebound survives the breaking stone.

**Duration** 0.50 s · **Takes** 5 · **Peak** -6.0 dBFS · **Format** Mono WAV

## Linked actions

[[Cue · Split Slate]]

## Rendered takes

| Take | Time (s) | Peak (dBFS) | RMS (dBFS) | Mono change (dB) | Onset (ms) | Seam ratio |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 0.502 | -6 | -21.838 | -0 | 0.091 | 0 |
| 2 | 0.535 | -6 | -19.916 | -0 | 0.113 | 0 |
| 3 | 0.516 | -6 | -21.689 | -0 | 0.136 | 0 |
| 4 | 0.506 | -6 | -23.007 | 0 | 0.113 | 0 |
| 5 | 0.513 | -6 | -21.474 | -0 | 0.068 | 0 |

## Layer timing

| Source | Material | Start (s) | Duration (s) | Gain |
| --- | --- | --- | --- | --- |
| struck | stone | 0 | 0.415 | 0.83 |
| struck | stone | 0.002 | 0.327 | 0.511 |
| rumble |  | 0.001 | 0.281 | 0.541 |
| noise |  | 0.002 | 0.087 | 0.513 |
| fracture | stone | 0.008 | 0.284 | 0.876 |
| rustle |  | 0.042 | 0.274 | 0.418 |
| struck | metal | 0.002 | 0.447 | 0.293 |
| struck | blade | 0.003 | 0.583 | 0.357 |
| fracture | stone | 0.039 | 0.374 | 0.57 |
| fracture | ceramic | 0.139 | 0.236 | 0.218 |

The latest measured onset is 0.14 ms after the trigger. Compare it against the action in [[Timed actions]] and audition all takes at gameplay cadence.

## Files

Source recipe in the pack is `Assets/Recipes/sound/pickaxe_ore.json`. The matching measurements are in `Assets/Reports/sound/pickaxe_ore.json`.

[[Sound design]] · [[Sound recipes]] · [[Asset recipes]]
