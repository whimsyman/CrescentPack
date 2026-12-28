---
tags: ["assets", "recipe", "cue"]
summary: "Charge in both palms and hold an energy beam through the release. The target option can redirect the beam and all bound impact layers to a part, attachment or world position."
---
# Cue · Channel

Charge in both palms and hold an energy beam through the release. The target option can redirect the beam and all bound impact layers to a part, attachment or world position.

**Motion** Beam Cast · **Marker** Charge · 0.17 s · **Visual** Energy Beam · **Sound** Channel Surge

## Linked actions

[[Motion · Beam Cast]] · [[Sound · Channel Surge]] · [[Effect · Energy Beam]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Charge | 10 | 0.167 |

The slowest measured audio onset is 0.95 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "beam_cast",
  "marker": "Charge",
  "sound": "channel_surge",
  "effect": "energy_beam",
  "volume": 0.52,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "look": [
      0,
      2.4,
      -10
    ],
    "distance": 18,
    "angle": 74,
    "rise": 16,
    "samples": [
      0.32,
      0.871,
      1.021,
      1.203,
      1.587,
      1.964,
      2.391
    ],
    "camera": [
      {
        "t": 0,
        "look": [
          0.73,
          2.581,
          0.334
        ],
        "angle": 89,
        "distance": 7.791,
        "rise": 19
      },
      {
        "t": 0.83267,
        "look": [
          1.13,
          2.654,
          0.441
        ],
        "angle": 102,
        "distance": 7.241,
        "rise": 8
      },
      {
        "t": 1.00067,
        "look": [
          0.733,
          2.612,
          -2.946
        ],
        "angle": 83,
        "distance": 11.24,
        "rise": 12
      },
      {
        "t": 1.14067,
        "look": [
          0,
          2.881,
          -10.477
        ],
        "angle": 79,
        "distance": 19.476,
        "rise": 16
      },
      {
        "t": 1.59067,
        "look": [
          0,
          2.475,
          -10.486
        ],
        "angle": 85,
        "distance": 18.431,
        "rise": 24
      },
      {
        "t": 2.00667,
        "look": [
          0,
          2.327,
          -11.871
        ],
        "angle": 117,
        "distance": 17.826,
        "rise": 19
      },
      {
        "t": 2.49467,
        "look": [
          0,
          1.969,
          -11.161
        ],
        "angle": 127,
        "distance": 17.935,
        "rise": 19
      },
      {
        "t": 2.94667,
        "look": [
          0,
          1.589,
          -10.739
        ],
        "angle": 131,
        "distance": 17.416,
        "rise": 17
      }
    ],
    "backAngle": -84,
    "backDistance": 19.77,
    "backRise": 25
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/channel.json`. The matching measurements are in `Assets/Reports/cue/channel.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
