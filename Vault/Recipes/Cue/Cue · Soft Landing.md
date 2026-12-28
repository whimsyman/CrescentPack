---
tags: ["assets", "recipe", "cue"]
summary: "A grounded dust burst with impact audio. Trigger the landing animation once on a confirmed fall."
---
# Cue · Soft Landing

A grounded dust burst with impact audio. Trigger the landing animation once on a confirmed fall.

**Motion** Quick Land · **Marker** Land · 0.03 s · **Visual** Dust Landing · **Sound** Land Heavy

## Linked actions

[[Motion · Quick Land]] · [[Sound · Land Heavy]] · [[Effect · Dust Landing]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Land | 1 | 0.033 |

The slowest measured audio onset is 0.14 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "quick_land",
  "marker": "Land",
  "effect": "dust_landing",
  "sound": "land_heavy",
  "volume": 0.56,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "distance": 10.4,
    "angle": 38
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/soft_landing.json`. The matching measurements are in `Assets/Reports/cue/soft_landing.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
