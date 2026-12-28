---
tags: ["assets", "recipe", "cue"]
summary: "Leaves and a tiny reward glint lift away as the avatar gathers the crop. Award the crop on the server."
---
# Cue · First Harvest

Leaves and a tiny reward glint lift away as the avatar gathers the crop. Award the crop on the server.

**Motion** Gather Crop · **Marker** Harvest · 0.43 s · **Visual** Harvest · **Sound** Collect Crop

## Linked actions

[[Motion · Gather Crop]] · [[Sound · Collect Crop]] · [[Effect · Harvest]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Harvest | 13 | 0.433 |

The slowest measured audio onset is 1.68 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Authored settings

```json
{
  "animation": "gather_crop",
  "marker": "Harvest",
  "effect": "harvest",
  "sound": "collect_crop",
  "volume": 0.56,
  "offset": [
    0,
    0,
    -2.25
  ],
  "view": {
    "distance": 10.4,
    "angle": 53
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/first_harvest.json`. The matching measurements are in `Assets/Reports/cue/first_harvest.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
