---
tags: ["assets", "recipe", "cue"]
summary: "Puffs of clay appear where a construction block would touch down as the hands release it."
---
# Cue · Stone Place

Puffs of clay appear where a construction block would touch down as the hands release it.

**Motion** Place Block · **Marker** Place · 0.60 s · **Visual** Dust Landing · **Sound** Hammer Build

## Linked actions

[[Motion · Place Block]] · [[Sound · Hammer Build]] · [[Effect · Dust Landing]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Place | 36 | 0.6 |

The slowest measured audio onset is 0.27 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "place_block",
  "marker": "Place",
  "effect": "dust_landing",
  "sound": "hammer_build",
  "volume": 0.56,
  "offset": [
    0,
    0,
    -1.874
  ],
  "view": {
    "stage": {
      "prop": "stoneblock",
      "keys": [
        {
          "t": -0.6,
          "at": [
            0,
            2.233,
            0.621
          ]
        },
        {
          "t": -0.333,
          "at": [
            0,
            2.206,
            0.699
          ]
        },
        {
          "t": -0.166,
          "at": [
            0,
            1.587,
            0.411
          ]
        },
        {
          "t": -0.05,
          "at": [
            0,
            0.541,
            0.115
          ]
        },
        {
          "t": 0,
          "at": [
            0,
            0,
            0
          ]
        }
      ]
    },
    "look": [
      0,
      2.137,
      1.12
    ],
    "angle": 44,
    "rise": 16,
    "distance": 8.417
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/stone_place.json`. The matching measurements are in `Assets/Reports/cue/stone_place.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
