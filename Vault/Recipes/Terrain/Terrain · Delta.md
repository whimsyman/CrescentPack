---
tags: ["assets", "recipe", "terrain"]
summary: "Three winding channels split a floodplain into quiet wetlands with clustered trees and dry natural levees."
---
# Terrain · Delta

Three winding channels split a floodplain into quiet wetlands with clustered trees and dry natural levees.

**Width** 440 studs · **Height** 69 studs · **Walkable dry samples** 92% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 31.7 / 2.0 studs · **Reachable from start** 47% by slope · **Footpaths** 2

## Route check

- delta · 440 studs square · 69.0 studs high · 10770 land triangles · 4400 water triangles.
- Native map estimate: 72% dry, 92% at or below 35° on dry land, 46% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use delta.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 440 × 69 × 440 studs. Fill native water separately up to 23.5 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 31.7, 2.0) relative to the map base center, 28 studs across and 46% connected by slope. Check headroom, props and collision in Studio.
- 19912 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 2. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 92 |
| Ground | 152 |
| LeafyGrass | 7624 |
| Rock | 366 |
| Sand | 3866 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "delta",
  "style": "low-poly",
  "seed": 44,
  "size": 440,
  "height": 69,
  "water": 0.34,
  "spawn": 26,
  "roughness": 0.44,
  "dressing": 0.81,
  "resolution": 66,
  "trails": 2
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/delta.json`. The matching measurements are in `Assets/Reports/terrain/delta.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
