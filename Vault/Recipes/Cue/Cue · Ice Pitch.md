---
tags: ["assets", "recipe", "cue"]
summary: "Gather frost in the hand and throw it onto an impact field ahead of the avatar."
---
# Cue · Ice Pitch

Gather frost in the hand and throw it onto an impact field ahead of the avatar.

**Motion** Frost Pitch · **Marker** Gather · 0.10 s · **Visual** Ice Lance · **Sound** Frost Flight

## Linked actions

[[Motion · Frost Pitch]] · [[Sound · Frost Flight]] · [[Effect · Ice Lance]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Gather | 6 | 0.1 |

The slowest measured audio onset is 0.82 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "frost_pitch",
  "marker": "Gather",
  "sound": "frost_flight",
  "effect": "ice_lance",
  "volume": 0.59,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "distance": 13.25,
    "angle": 55,
    "rise": 22,
    "look": [
      0,
      2.15,
      -6.72
    ],
    "camera": [
      {
        "t": 0,
        "look": [
          0.39,
          2.84,
          -0.26
        ],
        "distance": 6.94,
        "angle": 15,
        "rise": 15
      },
      {
        "t": 0.752,
        "look": [
          0.24,
          2.89,
          -0.55
        ],
        "distance": 6.71,
        "angle": 23,
        "rise": 17
      },
      {
        "t": 0.902,
        "look": [
          0.328,
          2.907,
          -0.769
        ],
        "distance": 7.12,
        "angle": 28,
        "rise": 16
      },
      {
        "t": 1.469,
        "look": [
          0.012,
          1.758,
          -11.64
        ],
        "distance": 11.79,
        "angle": 44,
        "rise": 26
      },
      {
        "t": 1.784,
        "look": [
          0,
          1.676,
          -12.64
        ],
        "distance": 11.05,
        "angle": 42,
        "rise": 24
      },
      {
        "t": 2.417,
        "look": [
          0,
          1.944,
          -13.02
        ],
        "distance": 9.575,
        "angle": 37,
        "rise": 19
      },
      {
        "t": 3.13,
        "look": [
          0,
          1.68,
          -12.757
        ],
        "distance": 10.315,
        "angle": 35,
        "rise": 24
      }
    ],
    "samples": [
      0.149,
      0.687,
      0.907,
      1.076,
      1.325,
      1.645,
      1.997
    ]
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/ice_pitch.json`. The matching measurements are in `Assets/Reports/cue/ice_pitch.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
