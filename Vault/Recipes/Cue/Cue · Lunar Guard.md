---
tags: ["assets", "recipe", "cue"]
summary: "The metal catch, guard sparks and arm deflection use a single Parry marker. A fast defensive reaction for duels."
---
# Cue · Lunar Guard

The metal catch, guard sparks and arm deflection use a single Parry marker. A fast defensive reaction for duels.

**Motion** Guard Catch · **Marker** Parry · 0.20 s · **Visual** Perfect Parry · **Sound** Parry

## Linked actions

[[Motion · Guard Catch]] · [[Sound · Parry]] · [[Effect · Perfect Parry]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Parry | 6 | 0.2 |

The slowest measured audio onset is 0.11 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "guard_catch",
  "marker": "Parry",
  "effect": "perfect_parry",
  "sound": "parry",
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

Source recipe in the pack is `Assets/Recipes/cue/lunar_guard.json`. The matching measurements are in `Assets/Reports/cue/lunar_guard.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
