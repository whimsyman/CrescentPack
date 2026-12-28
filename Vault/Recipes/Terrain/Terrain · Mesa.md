---
tags: ["assets", "recipe", "terrain"]
summary: "Wind-cut sandstone towers, stone pinnacles and a terraced desert shelf above a flat racing floor."
---
# Terrain · Mesa

Wind-cut sandstone towers, stone pinnacles and a terraced desert shelf above a flat racing floor.

**Width** 512 studs · **Height** 132 studs · **Walkable dry samples** 69% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 24.2 / 2.0 studs · **Reachable from start** 55% by slope · **Footpaths** 3

## Route check

- mesa · 512 studs square · 132.0 studs high · 11668 land triangles · 0 water triangles.
- Native map estimate: 100% dry, 68% at or below 35° on dry land, 55% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use mesa.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 512 × 132 × 512 studs. Fill native water separately up to 4.0 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 24.2, 2.0) relative to the map base center, 28 studs across and 55% connected by slope. Check headroom, props and collision in Studio.
- 8193 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 3. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.

## Material samples

| Material | Samples |
| --- | --- |
| Ground | 1368 |
| Sand | 10012 |
| Sandstone | 5004 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "mesa",
  "style": "low-poly",
  "seed": 717,
  "size": 512,
  "height": 132,
  "water": 0.03,
  "spawn": 38,
  "roughness": 0.52,
  "dressing": 0.65,
  "resolution": 68,
  "trails": 3
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/mesa.json`. The matching measurements are in `Assets/Reports/terrain/mesa.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
