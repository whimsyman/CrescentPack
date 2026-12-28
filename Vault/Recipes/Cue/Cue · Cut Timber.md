---
tags: ["assets", "recipe", "cue"]
summary: "A lumber swing comes through from the right. Chips burst at the foot of the tree on the Hit marker."
---
# Cue · Cut Timber

A lumber swing comes through from the right. Chips burst at the foot of the tree on the Hit marker.

**Motion** Woodcut · **Marker** Hit · 0.50 s · **Visual** Timber Chip · **Sound** Axe Log

## Linked actions

[[Motion · Woodcut]] · [[Sound · Axe Log]] · [[Effect · Timber Chip]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 15 | 0.5 |

The slowest measured audio onset is 0.34 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "woodcut",
  "marker": "Hit",
  "effect": "timber_chip",
  "sound": "axe_log",
  "volume": 0.56,
  "offset": [
    0,
    0,
    -2.7
  ],
  "view": {
    "distance": 10.4,
    "angle": 53
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/cut_timber.json`. The matching measurements are in `Assets/Reports/cue/cut_timber.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
