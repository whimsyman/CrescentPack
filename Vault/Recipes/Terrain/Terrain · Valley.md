---
tags: ["assets", "recipe", "terrain"]
summary: "A realistic valley landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Valley

A realistic valley landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 102 studs · **Walkable dry samples** 64% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 32.4 / 2.0 studs · **Reachable from start** 37% by slope · **Footpaths** 1

## Route check

- valley · 384 studs square · 102.0 studs high · 18764 land triangles · 2317 water triangles.
- Native map estimate: 92% dry, 63% at or below 35° on dry land, 37% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use valley.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 102 × 384 studs. Fill native water separately up to 17.3 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 32.4, 2.0) relative to the map base center, 28 studs across and 37% connected by slope. Check headroom, props and collision in Studio.
- 16756 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 1. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 356 |
| Ground | 76 |
| LeafyGrass | 3903 |
| Rock | 1142 |
| Sand | 857 |
| Slate | 658 |
| Snow | 2224 |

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
  "spawn": 21,
  "trails": 1,
  "dressing": 0.603
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/valley.json`. The matching measurements are in `Assets/Reports/terrain/valley.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
