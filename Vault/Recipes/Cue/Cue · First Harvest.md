---
tags: ["assets", "recipe", "cue"]
summary: "Leaves and a tiny reward glint lift away as the avatar gathers the crop. Award the crop on the server."
---
# Cue · First Harvest

Leaves and a tiny reward glint lift away as the avatar gathers the crop. Award the crop on the server.

**Motion** Gather Crop · **Marker** Harvest · 0.42 s · **Visual** Harvest · **Sound** Collect Crop

## Linked actions

[[Motion · Gather Crop]] · [[Sound · Collect Crop]] · [[Effect · Harvest]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Harvest | 25 | 0.417 |

The slowest measured audio onset is 1.68 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "gather_crop",
  "marker": "Harvest",
  "effect": "harvest",
  "sound": "collect_crop",
  "volume": 0.56,
  "offset": [
    0,
    0,
    -2.174
  ],
  "view": {
    "look": [
      0,
      2.312,
      1.031
    ],
    "angle": 43,
    "rise": 16,
    "distance": 8.317,
    "stage": [
      "soil",
      {
        "prop": "squash",
        "keys": [
          {
            "t": -0.417,
            "at": [
              0,
              0.253,
              0
            ],
            "turn": [
              0,
              34,
              0
            ],
            "scale": 1.116
          },
          {
            "t": 0,
            "at": [
              0,
              0.253,
              0
            ],
            "turn": [
              0,
              33,
              0
            ],
            "scale": 1.116
          },
          {
            "t": 0.076,
            "at": [
              0,
              0.261,
              0.002
            ],
            "turn": [
              0,
              21,
              0
            ],
            "scale": 1.084
          },
          {
            "t": 0.234,
            "at": [
              0,
              1.198,
              0.376
            ],
            "turn": [
              0,
              48,
              0
            ],
            "scale": 1.213
          },
          {
            "t": 0.364,
            "at": [
              0,
              2.044,
              0.757
            ],
            "turn": [
              0,
              88,
              0
            ],
            "scale": 1.148
          },
          {
            "t": 0.59,
            "at": [
              0,
              2.048,
              0.798
            ],
            "turn": [
              0,
              163,
              0
            ],
            "scale": 0
          }
        ]
      }
    ]
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/first_harvest.json`. The matching measurements are in `Assets/Reports/cue/first_harvest.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
