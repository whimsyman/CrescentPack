---
tags: ["assets", "recipe", "cue"]
summary: "The potion gesture starts a quiet spiral of healing particles as the cup tips toward the face."
---
# Cue · Field Tonic

The potion gesture starts a quiet spiral of healing particles as the cup tips toward the face.

**Motion** Potion Drink · **Marker** Drink · 0.73 s · **Visual** Heal · **Sound** Heal

## Linked actions

[[Motion · Potion Drink]] · [[Sound · Heal]] · [[Effect · Heal]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Drink | 44 | 0.733 |

The slowest measured audio onset is 16.58 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "potion_drink",
  "marker": "Drink",
  "effect": "heal",
  "sound": "heal",
  "volume": 0.56,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "look": [
      0,
      3.071,
      -0.12
    ],
    "distance": 8.317,
    "angle": -42,
    "rise": 11
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/field_tonic.json`. The matching measurements are in `Assets/Reports/cue/field_tonic.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
