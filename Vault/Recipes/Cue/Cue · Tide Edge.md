---
tags: ["assets", "recipe", "cue"]
summary: "Sword and painted edge follow one R15 swing. All layers sample the same motion."
---
# Cue · Tide Edge

Sword and painted edge follow one R15 swing. All layers sample the same motion.

**Motion** Tide Cut · **Marker** CutStart · 0.25 s · **Visual** Sword Slash · **Sound** Sword Whoosh

## Linked actions

[[Motion · Tide Cut]] · [[Sound · Sword Whoosh]] · [[Effect · Sword Slash]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| CutStart | 15 | 0.25 |

The slowest measured audio onset is 7.37 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "tide_cut",
  "marker": "CutStart",
  "sound": "sword_whoosh",
  "effect": "sword_slash",
  "volume": 0.7,
  "offset": [
    0,
    0,
    0
  ],
  "view": {
    "distance": 11.75,
    "angle": -18,
    "rise": 19,
    "look": [
      0,
      2.3,
      -0.64
    ]
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/tide_edge.json`. The matching measurements are in `Assets/Reports/cue/tide_edge.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
