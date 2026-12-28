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
| Place | 18 | 0.6 |

The slowest measured audio onset is 0.23 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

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
    -2.5
  ],
  "view": {
    "distance": 10.4,
    "angle": 53
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/stone_place.json`. The matching measurements are in `Assets/Reports/cue/stone_place.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
