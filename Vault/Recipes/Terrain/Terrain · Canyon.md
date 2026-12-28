---
tags: ["assets", "recipe", "terrain"]
summary: "A low-poly canyon landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Canyon

A low-poly canyon landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 74 studs · **Walkable dry samples** 72% · **Output** GLB + height and material maps · **Suggested ground** 54.0 / 53.5 / -66.0 studs · **Reachable from start** 26% by slope

## Route check

- canyon · 384 studs square · 74.0 studs high · 4224 land triangles · 858 water triangles.
- Native map estimate: 81% dry, 71% at or below 35° on dry land, 5% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use canyon.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 74 × 384 studs. Fill native water separately up to 11.8 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (54.0, 53.5, -66.0) relative to the map base center, 28 studs across and 26% connected by slope. Check headroom, props and collision in Studio.
- 4410 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- The center has little connected walkable ground. Widen spawn, lower height or move the start before playtesting.

## Material samples

| Material | Samples |
| --- | --- |
| Ground | 1254 |
| Sand | 1999 |
| Sandstone | 5963 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "canyon",
  "seed": 166,
  "style": "low-poly",
  "size": 384,
  "water": 0.16,
  "height": 74,
  "spawn": 21
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/canyon.json`. The matching measurements are in `Assets/Reports/terrain/canyon.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
