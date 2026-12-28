---
tags: ["assets", "recipe", "terrain"]
summary: "A realistic valley landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Valley

A realistic valley landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 102 studs · **Walkable dry samples** 55% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 39.8 / 2.0 studs · **Reachable from start** 29% by slope

## Route check

- valley · 384 studs square · 102.0 studs high · 18424 land triangles · 1264 water triangles.
- Native map estimate: 94% dry, 55% at or below 35° on dry land, 28% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use valley.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 102 × 384 studs. Fill native water separately up to 17.3 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 39.8, 2.0) relative to the map base center, 28 studs across and 28% connected by slope. Check headroom, props and collision in Studio.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 480 |
| LeafyGrass | 3529 |
| Rock | 1585 |
| Sand | 719 |
| Slate | 769 |
| Snow | 2134 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "valley",
  "seed": 810,
  "style": "realistic",
  "size": 384,
  "water": 0.17,
  "height": 102,
  "spawn": 21
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/valley.json`. The matching measurements are in `Assets/Reports/terrain/valley.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
