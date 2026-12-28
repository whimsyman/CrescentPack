---
tags: ["assets", "recipe", "cue"]
summary: "The sword cut leaves three painted edges in space. Use it with a short, fast melee attack."
---
# Cue · Violet Edge

The sword cut leaves three painted edges in space. Use it with a short, fast melee attack.

**Motion** Sword Strike · **Marker** Hit · 0.47 s · **Visual** Blade Fan · **Sound** Sword Whoosh

## Linked actions

[[Motion · Sword Strike]] · [[Sound · Sword Whoosh]] · [[Effect · Blade Fan]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 14 | 0.467 |

The slowest measured audio onset is 6.01 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "sword_strike",
  "marker": "Hit",
  "effect": "blade_fan",
  "sound": "sword_whoosh",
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

Source recipe in the pack is `Assets/Recipes/cue/violet_edge.json`. The matching measurements are in `Assets/Reports/cue/violet_edge.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
