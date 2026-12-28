---
tags: ["assets", "recipe", "terrain"]
summary: "A low-poly dunes landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Dunes

A low-poly dunes landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 58 studs · **Walkable dry samples** 75% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 22.6 / 2.0 studs · **Reachable from start** 41% by slope

## Route check

- dunes · 384 studs square · 58.0 studs high · 8120 land triangles · 0 water triangles.
- Native map estimate: 100% dry, 75% at or below 35° on dry land, 40% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use dunes.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 58 × 384 studs. Fill native water separately up to 0.0 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 22.6, 2.0) relative to the map base center, 28 studs across and 40% connected by slope. Check headroom, props and collision in Studio.
- 2289 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.

## Material samples

| Material | Samples |
| --- | --- |
| Sand | 8223 |
| Sandstone | 993 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "dunes",
  "seed": 257,
  "style": "low-poly",
  "size": 384,
  "water": 0,
  "height": 58,
  "spawn": 21,
  "resolution": 58,
  "roughness": 0.61,
  "dressing": 0.5
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/dunes.json`. The matching measurements are in `Assets/Reports/terrain/dunes.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
