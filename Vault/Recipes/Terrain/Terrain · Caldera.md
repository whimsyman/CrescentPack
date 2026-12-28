---
tags: ["assets", "recipe", "terrain"]
summary: "A low-poly caldera landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Caldera

A low-poly caldera landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 146 studs · **Walkable dry samples** 17% · **Output** GLB + height and material maps · **Suggested ground** -18.0 / 51.9 / 122.0 studs · **Reachable from start** 2% by slope

## Route check

- caldera · 384 studs square · 146.0 studs high · 9176 land triangles · 6127 water triangles.
- Native map estimate: 37% dry, 17% at or below 35° on dry land, 0% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use caldera.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 146 × 384 studs. Fill native water separately up to 45.3 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (-18.0, 51.9, 122.0) relative to the map base center, 12 studs across and 2% connected by slope. Check headroom, props and collision in Studio.
- 2226 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- The center has little connected walkable ground. Widen spawn, lower height or move the start before playtesting.

## Material samples

| Material | Samples |
| --- | --- |
| Basalt | 8941 |
| Slate | 275 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "caldera",
  "seed": 465,
  "style": "low-poly",
  "size": 384,
  "water": 0.31,
  "height": 146,
  "spawn": 0,
  "resolution": 62,
  "roughness": 0.64,
  "dressing": 0.53
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/caldera.json`. The matching measurements are in `Assets/Reports/terrain/caldera.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
