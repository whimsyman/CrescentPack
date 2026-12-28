---
tags: ["assets", "recipe", "terrain"]
summary: "A realistic tundra landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Tundra

A realistic tundra landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 102 studs · **Walkable dry samples** 60% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 39.8 / 2.0 studs · **Reachable from start** 35% by slope

## Route check

- tundra · 384 studs square · 102.0 studs high · 18424 land triangles · 665 water triangles.
- Native map estimate: 97% dry, 60% at or below 35° on dry land, 35% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use tundra.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 102 × 384 studs. Fill native water separately up to 15.3 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 39.8, 2.0) relative to the map base center, 28 studs across and 35% connected by slope. Check headroom, props and collision in Studio.
- 8538 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.

## Material samples

| Material | Samples |
| --- | --- |
| Glacier | 995 |
| Slate | 1709 |
| Snow | 6512 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "tundra",
  "seed": 26,
  "style": "realistic",
  "size": 384,
  "water": 0.15,
  "height": 102,
  "spawn": 21,
  "dressing": 0.4
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/tundra.json`. The matching measurements are in `Assets/Reports/terrain/tundra.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
