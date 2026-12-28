---
tags: ["assets", "recipe", "cue"]
summary: "A double violet slash with a high recoil. One CutStart launches both trails. Each contact has a separate Hit marker."
---
# Cue · Twilight Cross

A double violet slash with a high recoil. One CutStart launches both trails. Each contact has a separate Hit marker.

**Motion** Crosscut · **Marker** CutStart · 0.25 s · **Visual** Slash Barrage · **Sound** Crossing Blades

## Linked actions

[[Motion · Crosscut]] · [[Sound · Crossing Blades]] · [[Effect · Slash Barrage]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| CutStart | 15 | 0.25 |

The slowest measured audio onset is 5.42 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "crosscut",
  "marker": "CutStart",
  "effect": "slash_barrage",
  "sound": "crossing_blades",
  "volume": 0.63,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "look": [
      0,
      2.17,
      -1.2
    ],
    "distance": 11.83,
    "angle": -7,
    "rise": 32,
    "samples": [
      0.267,
      0.325,
      0.372,
      0.479,
      0.528,
      0.593,
      0.765
    ],
    "backRise": 17
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/twilight_cross.json`. The matching measurements are in `Assets/Reports/cue/twilight_cross.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
