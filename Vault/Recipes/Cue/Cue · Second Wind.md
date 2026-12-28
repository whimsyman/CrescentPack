---
tags: ["assets", "recipe", "cue"]
summary: "Kick at the apex and fall into Quick Land. Apply upward displacement in gameplay. The cue previews the arc and leaves a burst of cold air at the kick."
---
# Cue · Second Wind

Kick at the apex and fall into Quick Land. Apply upward displacement in gameplay. The cue previews the arc and leaves a burst of cold air at the kick.

**Motion** Air Kick · **Marker** Kick · 0.07 s · **Visual** Air Jump · **Sound** Double Jump

## Linked actions

[[Motion · Air Kick]] · [[Sound · Double Jump]] · [[Effect · Air Jump]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Kick | 4 | 0.067 |

The slowest measured audio onset is 0.36 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "air_kick",
  "marker": "Kick",
  "effect": "air_jump",
  "sound": "double_jump",
  "volume": 0.62,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "look": [
      0,
      4.713,
      -0.31
    ],
    "distance": 11.417,
    "angle": 147,
    "rise": 10,
    "samples": [
      0.033,
      0.1,
      0.171,
      0.261,
      0.413,
      0.576,
      0.767
    ]
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/second_wind.json`. The matching measurements are in `Assets/Reports/cue/second_wind.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
