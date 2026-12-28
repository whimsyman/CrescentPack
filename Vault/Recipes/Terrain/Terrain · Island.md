---
tags: ["assets", "recipe", "terrain"]
summary: "A low-poly island landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Island

A low-poly island landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 112 studs · **Walkable dry samples** 84% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 71.7 / 2.0 studs · **Reachable from start** 31% by slope

## Route check

- island · 384 studs square · 112.0 studs high · 4224 land triangles · 2864 water triangles.
- Native map estimate: 37% dry, 84% at or below 35° on dry land, 30% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use island.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 112 × 384 studs. Fill native water separately up to 35.8 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 71.7, 2.0) relative to the map base center, 28 studs across and 30% connected by slope. Check headroom, props and collision in Studio.
- 13242 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 955 |
| LeafyGrass | 1872 |
| Rock | 162 |
| Sand | 6222 |
| Slate | 5 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "island",
  "seed": 31,
  "style": "low-poly",
  "size": 384,
  "water": 0.32,
  "height": 112,
  "spawn": 21
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/island.json`. The matching measurements are in `Assets/Reports/terrain/island.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
