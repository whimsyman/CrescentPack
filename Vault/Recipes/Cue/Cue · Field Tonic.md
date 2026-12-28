---
tags: ["assets", "recipe", "cue"]
summary: "The potion gesture starts a quiet spiral of healing particles as the cup tips toward the face."
---
# Cue · Field Tonic

The potion gesture starts a quiet spiral of healing particles as the cup tips toward the face.

**Motion** Potion Drink · **Marker** Drink · 0.70 s · **Visual** Heal · **Sound** Heal

## Linked actions

[[Motion · Potion Drink]] · [[Sound · Heal]] · [[Effect · Heal]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Drink | 21 | 0.7 |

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
    "distance": 14.2,
    "angle": 38
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/field_tonic.json`. The matching measurements are in `Assets/Reports/cue/field_tonic.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
