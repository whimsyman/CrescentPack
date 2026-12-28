---
tags: ["assets", "recipe", "cue"]
summary: "Cracked ice and a rim of frost catch up with an overhead slam. Keep the damage radius server-owned."
---
# Cue · Frost Quake

Cracked ice and a rim of frost catch up with an overhead slam. Keep the damage radius server-owned.

**Motion** Ground Slam · **Marker** Hit · 0.67 s · **Visual** Glacier Break · **Sound** Ice Burst

## Linked actions

[[Motion · Ground Slam]] · [[Sound · Ice Burst]] · [[Effect · Glacier Break]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 20 | 0.667 |

The slowest measured audio onset is 0.20 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "ground_slam",
  "marker": "Hit",
  "effect": "glacier_break",
  "sound": "ice_burst",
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

Source recipe in the pack is `Assets/Recipes/cue/frost_quake.json`. The matching measurements are in `Assets/Reports/cue/frost_quake.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
