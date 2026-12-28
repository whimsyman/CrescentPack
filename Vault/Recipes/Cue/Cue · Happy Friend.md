---
tags: ["assets", "recipe", "cue"]
summary: "A companion chirps when the palm lands. Each of two pats uses a different take when both IDs are present."
---
# Cue · Happy Friend

A companion chirps when the palm lands. Each of two pats uses a different take when both IDs are present.

**Motion** Pet Pat · **Marker** Pat · 0.48 s · **Visual** Pet Affection · **Sound** Pet Chirp

## Linked actions

[[Motion · Pet Pat]] · [[Sound · Pet Chirp]] · [[Effect · Pet Affection]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Pat | 29 | 0.483 |
| Pat | 47 | 0.783 |

The slowest measured audio onset is 0.54 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "pet_pat",
  "marker": "Pat",
  "effect": "pet_affection",
  "sound": "pet_chirp",
  "volume": 0.56,
  "offset": [
    1.123,
    0,
    -2.091
  ],
  "view": {
    "look": [
      -0.716,
      2.531,
      1.211
    ],
    "angle": -23,
    "rise": 14,
    "distance": 7.956,
    "stage": {
      "prop": "pet",
      "keys": [
        {
          "t": 0,
          "turn": [
            0,
            3,
            0
          ]
        },
        {
          "t": 0.093,
          "turn": [
            0,
            -4,
            -3
          ],
          "scale": 0.931
        },
        {
          "t": 0.176,
          "scale": 1,
          "turn": [
            0,
            -11,
            3
          ]
        },
        {
          "t": 0.3,
          "turn": [
            0,
            -14,
            1
          ]
        },
        {
          "t": 0.47,
          "at": [
            0,
            0.141,
            0
          ],
          "turn": [
            -4,
            -21,
            5
          ]
        },
        {
          "t": 0.663,
          "at": [
            0,
            0,
            0
          ],
          "turn": [
            0,
            -24,
            0
          ]
        }
      ]
    }
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/happy_friend.json`. The matching measurements are in `Assets/Reports/cue/happy_friend.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
