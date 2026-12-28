---
tags: ["assets", "recipe", "cue"]
summary: "A violet overhead cut with the outer edge attached to the sword tip. Three strokes peel away and fade at different rates."
---
# Cue · Violet Edge

A violet overhead cut with the outer edge attached to the sword tip. Three strokes peel away and fade at different rates.

**Motion** Sword Strike · **Marker** CutStart · 0.37 s · **Visual** Blade Fan · **Sound** Sword Whoosh

## Linked actions

[[Motion · Sword Strike]] · [[Sound · Sword Whoosh]] · [[Effect · Blade Fan]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| CutStart | 22 | 0.367 |

The slowest measured audio onset is 7.37 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "sword_strike",
  "marker": "CutStart",
  "effect": "blade_fan",
  "sound": "sword_whoosh",
  "volume": 0.56,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "look": [
      0.16,
      3.687,
      -1.14
    ],
    "distance": 11.46,
    "angle": 74,
    "rise": 9,
    "samples": [
      0.31,
      0.394,
      0.428,
      0.49,
      0.561,
      0.661,
      0.846
    ],
    "backAngle": -25,
    "backRise": 23
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/violet_edge.json`. The matching measurements are in `Assets/Reports/cue/violet_edge.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
