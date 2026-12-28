---
tags: ["assets", "recipe", "cue"]
summary: "A short forging stroke. Sparks and a steel ring follow the hammer as it rebounds from the hot billet."
---
# Cue · Iron Bloom

A short forging stroke. Sparks and a steel ring follow the hammer as it rebounds from the hot billet.

**Motion** Forge Strike · **Marker** Hit · 0.43 s · **Visual** Forge Hit · **Sound** Anvil Forge

## Linked actions

[[Motion · Forge Strike]] · [[Sound · Anvil Forge]] · [[Effect · Forge Hit]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 26 | 0.433 |

The slowest measured audio onset is 0.18 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "forge_strike",
  "marker": "Hit",
  "effect": "forge_hit",
  "sound": "anvil_forge",
  "volume": 0.62,
  "offset": [
    0,
    0,
    -3.081
  ],
  "view": {
    "look": [
      0,
      2.991,
      2.038
    ],
    "distance": 9.117,
    "angle": -47,
    "rise": 14,
    "samples": [
      0.061,
      0.2703,
      0.3913,
      0.4333,
      0.5003,
      0.6463,
      0.8773
    ]
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/iron_bloom.json`. The matching measurements are in `Assets/Reports/cue/iron_bloom.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
