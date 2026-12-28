---
tags: ["assets", "recipe", "terrain"]
summary: "A realistic alpine landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Alpine

A realistic alpine landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 158 studs · **Walkable dry samples** 46% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 90.1 / 2.0 studs · **Reachable from start** 10% by slope

## Route check

- alpine · 384 studs square · 158.0 studs high · 18424 land triangles · 0 water triangles.
- Native map estimate: 100% dry, 45% at or below 35° on dry land, 10% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use alpine.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 158 × 384 studs. Fill native water separately up to 23.7 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 90.1, 2.0) relative to the map base center, 28 studs across and 10% connected by slope. Check headroom, props and collision in Studio.
- 11340 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 2456 |
| LeafyGrass | 1784 |
| Rock | 1556 |
| Slate | 2256 |
| Snow | 1164 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "alpine",
  "seed": 217,
  "style": "realistic",
  "size": 384,
  "water": 0.15,
  "height": 158,
  "spawn": 21,
  "dressing": 0.42
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/alpine.json`. The matching measurements are in `Assets/Reports/terrain/alpine.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
