---
tags: ["assets", "recipe", "cue"]
summary: "Drive the long axe edge into the top of a stump, then lift clear of the falling chips."
---
# Cue · Cut Timber

Drive the long axe edge into the top of a stump, then lift clear of the falling chips.

**Motion** Woodcut · **Marker** Hit · 0.50 s · **Visual** Timber Chip · **Sound** Axe Log

## Linked actions

[[Motion · Woodcut]] · [[Sound · Axe Log]] · [[Effect · Timber Chip]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 30 | 0.5 |

The slowest measured audio onset is 0.27 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "woodcut",
  "marker": "Hit",
  "effect": "timber_chip",
  "sound": "axe_log",
  "volume": 0.62,
  "offset": [
    -0.017,
    0,
    -3.465
  ],
  "view": {
    "look": [
      0,
      2.991,
      2.038
    ],
    "distance": 9.117,
    "angle": -73,
    "rise": 14,
    "samples": [
      0.061,
      0.337,
      0.458,
      0.5,
      0.567,
      0.713,
      0.944
    ]
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/cut_timber.json`. The matching measurements are in `Assets/Reports/cue/cut_timber.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
