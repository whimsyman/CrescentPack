---
tags: ["assets", "recipe", "cue"]
summary: "A companion chirps when the palm lands. Each of two pats uses a different take when both IDs are present."
---
# Cue · Happy Friend

A companion chirps when the palm lands. Each of two pats uses a different take when both IDs are present.

**Motion** Pet Pat · **Marker** Pat · 0.47 s · **Visual** Pet Affection · **Sound** Pet Chirp

## Linked actions

[[Motion · Pet Pat]] · [[Sound · Pet Chirp]] · [[Effect · Pet Affection]]

## Synchronization

| Event | Frame | Time (s) |
| --- | --- | --- |
| Pat | 14 | 0.467 |
| Pat | 24 | 0.8 |

The slowest measured audio onset is 0.54 ms after the cue. Compare that take against the first visible effect frame. Bind once before playback. Handle interruption and disconnect on cleanup.

## Review

- The preview shows the first event. Each matching marker triggers a fresh cue in Studio.

## Authored settings

```json
{
  "animation": "pet_pat",
  "marker": "Pat",
  "effect": "pet_affection",
  "sound": "pet_chirp",
  "volume": 0.56,
  "offset": [
    0,
    0,
    -2.35
  ],
  "view": {
    "distance": 10.4,
    "angle": 53
  }
}
```

## Files

Source recipe in the pack is `Assets/Recipes/cue/happy_friend.json`. The matching measurements are in `Assets/Reports/cue/happy_friend.json`.

[[Timed actions]] · [[Cue recipes]] · [[Asset recipes]]
