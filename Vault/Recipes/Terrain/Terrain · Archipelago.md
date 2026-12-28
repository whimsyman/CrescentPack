---
tags: ["assets", "recipe", "terrain"]
summary: "A low-poly archipelago landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Archipelago

A low-poly archipelago landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 86 studs · **Walkable dry samples** 44% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 48.6 / 2.0 studs · **Reachable from start** 9% by slope · **Footpaths** 1

## Route check

- archipelago · 384 studs square · 86.0 studs high · 12950 land triangles · 8823 water triangles.
- Native map estimate: 39% dry, 43% at or below 35° on dry land, 8% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use archipelago.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 86 × 384 studs. Fill native water separately up to 21.5 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 48.6, 2.0) relative to the map base center, 28 studs across and 8% connected by slope. Check headroom, props and collision in Studio.
- 6916 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 1. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.
- The center has little connected walkable ground. Widen spawn, lower height or move the start before playtesting.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 462 |
| Ground | 46 |
| LeafyGrass | 1136 |
| Rock | 1247 |
| Sand | 6005 |
| Slate | 320 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "archipelago",
  "seed": 51,
  "style": "low-poly",
  "size": 384,
  "water": 0.25,
  "height": 86,
  "spawn": 21,
  "trails": 1,
  "resolution": 74,
  "roughness": 0.482,
  "dressing": 0.615
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/archipelago.json`. The matching measurements are in `Assets/Reports/terrain/archipelago.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
