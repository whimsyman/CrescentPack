---
tags: ["assets", "recipe", "terrain"]
summary: "A low-poly island landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Island

A low-poly island landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 112 studs · **Walkable dry samples** 63% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 71.7 / 2.0 studs · **Reachable from start** 21% by slope · **Footpaths** 2

## Route check

- island · 384 studs square · 112.0 studs high · 10642 land triangles · 6722 water triangles.
- Native map estimate: 36% dry, 63% at or below 35° on dry land, 21% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use island.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 112 × 384 studs. Fill native water separately up to 35.8 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 71.7, 2.0) relative to the map base center, 28 studs across and 21% connected by slope. Check headroom, props and collision in Studio.
- 8082 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 2. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 581 |
| Ground | 88 |
| LeafyGrass | 1532 |
| Rock | 564 |
| Sand | 6167 |
| Slate | 284 |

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
  "spawn": 21,
  "trails": 2,
  "resolution": 66,
  "roughness": 0.52,
  "dressing": 0.64
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/island.json`. The matching measurements are in `Assets/Reports/terrain/island.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
