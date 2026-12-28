---
tags: ["assets", "recipe", "cue"]
summary: "A compact R6 swipe with a broad crescent marking the direction of the hit."
---
# Cue · Classic Swipe

A compact R6 swipe with a broad crescent marking the direction of the hit.

**Motion** R6 Swipe · **Marker** Hit · 0.33 s · **Visual** Sword Slash · **Sound** Sword Whoosh

## Linked actions

[[Motion · R6 Swipe]] · [[Sound · Sword Whoosh]] · [[Effect · Sword Slash]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 10 | 0.333 |

The slowest measured audio onset is 6.01 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "r6_swipe",
  "marker": "Hit",
  "effect": "sword_slash",
  "sound": "sword_whoosh",
  "volume": 0.56,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "distance": 14.9,
    "look": [
      0,
      2.5,
      -1.7
    ],
    "angle": 38
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/classic_swipe.json`. The matching measurements are in `Assets/Reports/cue/classic_swipe.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
