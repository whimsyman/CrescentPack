---
tags: ["assets", "recipe", "terrain"]
summary: "Ochre pasture on a folded plateau above two glacial tarns. A generous dry saddle gives room for a camp."
---
# Terrain · Highlands

Ochre pasture on a folded plateau above two glacial tarns. A generous dry saddle gives room for a camp.

**Width** 448 studs · **Height** 98 studs · **Walkable dry samples** 82% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 42.1 / 2.0 studs · **Reachable from start** 64% by slope · **Footpaths** 3

## Route check

- highlands · 448 studs square · 98.0 studs high · 8658 land triangles · 1033 water triangles.
- Native map estimate: 90% dry, 82% at or below 35° on dry land, 63% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use highlands.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 448 × 98 × 448 studs. Fill native water separately up to 30.4 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 42.1, 2.0) relative to the map base center, 28 studs across and 63% connected by slope. Check headroom, props and collision in Studio.
- 19832 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 3. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 9109 |
| Ground | 244 |
| Rock | 1944 |
| Sand | 1247 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "highlands",
  "style": "low-poly",
  "seed": 84,
  "size": 448,
  "height": 98,
  "water": 0.31,
  "spawn": 25,
  "roughness": 0.58,
  "dressing": 0.76,
  "resolution": 58,
  "trails": 3
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/highlands.json`. The matching measurements are in `Assets/Reports/terrain/highlands.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
