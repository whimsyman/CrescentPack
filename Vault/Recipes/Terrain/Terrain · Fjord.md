---
tags: ["assets", "recipe", "terrain"]
summary: "A long, flooded inlet between pine-covered ridges. Start on the near bank and cross by boat to the snow line."
---
# Terrain · Fjord

A long, flooded inlet between pine-covered ridges. Start on the near bank and cross by boat to the snow line.

**Width** 512 studs · **Height** 157 studs · **Walkable dry samples** 42% · **Output** GLB + height and material maps · **Suggested ground** 2.0 / 64.4 / 2.0 studs · **Reachable from start** 10% by slope · **Footpaths** 1

## Route check

- fjord · 512 studs square · 157.0 studs high · 9414 land triangles · 2087 water triangles.
- Native map estimate: 81% dry, 42% at or below 35° on dry land, 9% of the total map reachable by slope from center. Green is walkable, rust is steep, blue is underwater.
- Use fjord.glb at one stud per unit for the mesh. Anchor Land, use precise collision for paths and disable collision on Water. For editable native terrain, import height.png and materials.png together in Terrain Editor at 512 × 157 × 512 studs. Fill native water separately up to 45.5 studs above the bottom.
- Yellow cross on traversal.png marks a possible start. Ground at (2.0, 64.4, 2.0) relative to the map base center, 28 studs across and 9% connected by slope. Check headroom, props and collision in Studio.
- 12444 decorative triangles. Disable collisions for Scenery. Native heightmaps contain ground only.
- Footpaths found: 1. Map-relative centerlines are stored in terrain.json. Test their width and collision with your avatar, especially near slopes and riverbanks.
- The center has little connected walkable ground. Widen spawn, lower height or move the start before playtesting.

## Material samples

| Material | Samples |
| --- | --- |
| Grass | 173 |
| Ground | 122 |
| LeafyGrass | 3539 |
| Rock | 1719 |
| Sand | 3277 |
| Slate | 2000 |
| Snow | 5554 |

See [[Route testing]].

## Authored settings

```json
{
  "biome": "fjord",
  "style": "low-poly",
  "seed": 22,
  "size": 512,
  "height": 157,
  "water": 0.29,
  "spawn": 27,
  "roughness": 0.73,
  "dressing": 0.85,
  "resolution": 62,
  "trails": 1
}
```

## Files

Source recipe in the pack is `Assets/Recipes/terrain/fjord.json`. The matching measurements are in `Assets/Reports/terrain/fjord.json`.

[[Terrain design]] · [[Terrain recipes]] · [[Asset recipes]]
