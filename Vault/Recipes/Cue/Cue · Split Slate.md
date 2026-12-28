---
tags: ["assets", "recipe", "cue"]
summary: "Time a mining strike to a burst of ore and a short stone ring. Put the ore roughly three studs in front."
---
# Cue · Split Slate

Time a mining strike to a burst of ore and a short stone ring. Put the ore roughly three studs in front.

**Motion** Mine Ore · **Marker** Hit · 0.57 s · **Visual** Ore Break · **Sound** Pickaxe Ore

## Linked actions

[[Motion · Mine Ore]] · [[Sound · Pickaxe Ore]] · [[Effect · Ore Break]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Hit | 17 | 0.567 |

The slowest measured audio onset is 0.16 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "mine_ore",
  "marker": "Hit",
  "effect": "ore_break",
  "sound": "pickaxe_ore",
  "volume": 0.56,
  "offset": [
    0,
    0,
    -2.9
  ],
  "view": {
    "distance": 10.4,
    "angle": 53
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/split_slate.json`. The matching measurements are in `Assets/Reports/cue/split_slate.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
