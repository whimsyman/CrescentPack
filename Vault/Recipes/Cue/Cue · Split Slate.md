---
tags: ["assets", "recipe", "cue"]
summary: "Catch the seam with the pick point. Ore fragments start at the Hit marker."
---
# Cue · Split Slate

Catch the seam with the pick point. Ore fragments start at the Hit marker.

**Motion** Mine Ore · **Marker** Hit · 0.57 s · **Visual** Ore Break · **Sound** Pickaxe Ore

## Linked actions

[[Motion · Mine Ore]] · [[Sound · Pickaxe Ore]] · [[Effect · Ore Break]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 34 | 0.567 |

The slowest measured audio onset is 0.14 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "mine_ore",
  "marker": "Hit",
  "effect": "ore_break",
  "sound": "pickaxe_ore",
  "volume": 0.62,
  "offset": [
    0.04,
    0,
    -3.549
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
      0.4037,
      0.5247,
      0.5667,
      0.6337,
      0.7797,
      1.0107
    ]
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/split_slate.json`. The matching measurements are in `Assets/Reports/cue/split_slate.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
