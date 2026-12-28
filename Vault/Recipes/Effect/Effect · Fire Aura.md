---
tags: ["assets", "recipe", "vfx"]
summary: "A burning power-up around a character that loops. Flames rise in a hollow ring so the character stays visible in the middle; dark smoke above them (light 0) keeps the shape readable by day. Pass the character to Effects.play and it follows."
---
# Effect · Fire Aura

A burning power-up around a character that loops. Flames rise in a hollow ring so the character stays visible in the middle; dark smoke above them (light 0) keeps the shape readable by day. Pass the character to Effects.play and it follows.

**Lifetime** 2.00 s · **Peak particles** 57 · **Layers** 6 · **Textures** 3

## Layer timeline

| Layer | Type | Start (s) | End (s) |
| --- | --- | --- | --- |
| flames | particles | 0 | 2.9 |
| hot core | particles | 0 | 2.6 |
| dark smoke | particles | 0 | 3.1 |
| embers | particles | 0 | 3.3 |
| ground glow | card | 0 | 2 |
| light | light | 0 | 2 |

Inspect the brightest frame at normal camera distance. White coverage reaches 0.36% in the preview. The renderer counted 142 emitted particles and 0 debris pieces. Check overlapping copies on the intended device.

## Files

Source recipe in the pack is `Assets/Recipes/effect/fire_aura.json`. The matching measurements are in `Assets/Reports/effect/fire_aura.json`.

[[Visual effects]] · [[Effect recipes]] · [[Asset recipes]]
