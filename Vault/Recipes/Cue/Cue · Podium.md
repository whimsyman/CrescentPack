---
tags: ["assets", "recipe", "cue"]
summary: "Two fountains of confetti fire from the sides as the winner raises both hands."
---
# Cue · Podium

Two fountains of confetti fire from the sides as the winner raises both hands.

**Motion** Celebrate · **Marker** Cheer · 0.40 s · **Visual** Finish Line · **Sound** Level Up

## Linked actions

[[Motion · Celebrate]] · [[Sound · Level Up]] · [[Effect · Finish Line]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Cheer | 12 | 0.4 |

The slowest measured audio onset is 0.16 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "celebrate",
  "marker": "Cheer",
  "effect": "finish_line",
  "sound": "level_up",
  "volume": 0.56,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "stage": [],
    "look": [
      0,
      3.327,
      0
    ],
    "distance": 10.641,
    "angle": -21,
    "rise": 14
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/podium.json`. The matching measurements are in `Assets/Reports/cue/podium.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
