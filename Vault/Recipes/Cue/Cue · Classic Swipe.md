---
tags: ["assets", "recipe", "cue"]
summary: "A compact R6 swipe with a broad crescent marking the direction of the hit."
---
# Cue · Classic Swipe

A compact R6 swipe with a broad crescent marking the direction of the hit.

**Motion** R6 Swipe · **Marker** CutStart · 0.23 s · **Visual** Sword Slash · **Sound** Sword Whoosh

## Linked actions

[[Motion · R6 Swipe]] · [[Sound · Sword Whoosh]] · [[Effect · Sword Slash]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| CutStart | 7 | 0.233 |

The slowest measured audio onset is 7.37 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "r6_swipe",
  "marker": "CutStart",
  "effect": "sword_slash",
  "sound": "sword_whoosh",
  "volume": 0.56,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "look": [
      0,
      2.516,
      -0.54
    ],
    "angle": 26,
    "distance": 10.57,
    "rise": 24
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/classic_swipe.json`. The matching measurements are in `Assets/Reports/cue/classic_swipe.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
