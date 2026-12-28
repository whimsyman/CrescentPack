---
tags: ["assets", "recipe", "terrain"]
summary: "A low-poly canyon landscape with editable Studio maps. Inspect traversal before you place the start."
---
# Terrain · Canyon

A low-poly canyon landscape with editable Studio maps. Inspect traversal before you place the start.

**Width** 384 studs · **Height** 74 studs · **Walkable dry samples** 79% · **Output** GLB + height and material maps · **Suggested ground** -70.0 / 58.4 / 6.0 studs · **Reachable from start** 40% by slope · **Footpaths** 1

## Route check

- canyon · 384 studs square · 74.0 studs high · 12684 land triangles · 1722 water triangles.
- Native map estimate: 91% dry, 78% at or below 35° on dry land, 7% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use canyon.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 384 × 74 × 384 studs. Fill native water separately up to 11.8 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (-70.0, 58.4, 6.0) relative to the map base center, 28 studs across and 40% connected by slope. Check headroom, props and collision in Studio.
- 7388 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 1. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.
- The center has little connected walkable ground. Widen spawn, lower height or move the start before playtesting.

## Material samples

| Material | Samples |
| --- | --- |
| Ground | 1787 |
| Sand | 1267 |
| Sandstone | 6162 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "canyon",
  "seed": 166,
  "style": "low-poly",
  "size": 384,
  "water": 0.16,
  "height": 74,
  "spawn": 21,
  "trails": 1,
  "resolution": 73,
  "roughness": 0.6,
  "dressing": 0.64
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/canyon.json`. The matching measurements are in `Assets/Reports/terrain/canyon.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
