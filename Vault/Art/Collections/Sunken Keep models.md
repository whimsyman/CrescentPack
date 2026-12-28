---
tags: ["assets", "models", "collection"]
summary: "Sunken Keep. A ruined tidal vault on an eight-stud grid. The counterweight gate slides between two stone arches. The chest's jaw closes on staggered teeth behind the front rail."
---
# Sunken Keep models

Sunken Keep. A ruined tidal vault on an eight-stud grid. The counterweight gate slides between two stone arches. The chest's jaw closes on staggered teeth behind the front rail.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Vault Arch | 3,280 | 8.448 × 12.307 × 3.435 studs | fit |
| Iron Gate | 6,720 | 8.448 × 12.307 × 3.435 studs | By mesh |
| Keep Wall | 1,552 | 7.973 × 7.983 × 2.114 studs | box |
| Rune Column | 1,272 | 1.826 × 8.086 × 2.6 studs | box |
| Flagstones | 1,380 | 7.986 × 0.486 × 7.984 studs | box |
| Keep Stairs | 2,856 | 7.967 × 11.705 × 12.064 studs | By mesh |
| Reliquary | 1,566 | 2.983 × 5.347 × 2.586 studs | By mesh |
| Ember Bowl | 1,688 | 3.013 × 5.856 × 3.022 studs | By mesh |
| Skeleton Key | 1,284 | 1.82 × 4.282 × 0.672 studs | none |
| Spike Trap | 2,468 | 5.719 × 2.771 × 5.733 studs | By mesh |
| Ancient Banner | 1,196 | 5.486 × 5.356 × 0.808 studs | none |
| Mimic Chest | 5,636 | 4.596 × 4.132 × 3.434 studs | By mesh |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Iron Gate | IronGate_Portcullis | 0 / 4.436 / -0 |
| Keep Stairs | KeepStairs_Tread00 | 0 / 0.333 / -5.478 |
| Keep Stairs | KeepStairs_Tread01 | 0 / 0.667 / -4.478 |
| Keep Stairs | KeepStairs_Tread02 | 0 / 1 / -3.478 |
| Keep Stairs | KeepStairs_Tread03 | 0 / 1.333 / -2.478 |
| Keep Stairs | KeepStairs_Tread04 | 0 / 1.667 / -1.478 |
| Keep Stairs | KeepStairs_Tread05 | 0 / 2 / -0.478 |
| Keep Stairs | KeepStairs_Tread06 | 0 / 2.333 / 0.522 |
| Keep Stairs | KeepStairs_Tread07 | -0 / 2.667 / 1.522 |
| Keep Stairs | KeepStairs_Tread08 | -0 / 3 / 2.522 |
| Keep Stairs | KeepStairs_Tread09 | -0 / 3.333 / 3.522 |
| Keep Stairs | KeepStairs_Tread10 | -0 / 3.667 / 4.522 |
| Keep Stairs | KeepStairs_Tread11 | -0 / 4 / 5.522 |
| Reliquary | Reliquary_Relic | 0 / 4.129 / -0 |
| Ember Bowl | EmberBowl_Fire | 0.082 / 3.052 / 0.005 |
| Ember Bowl | EmberBowl_Fire_Glow | 0.082 / 3.052 / 0.005 |
| Spike Trap | SpikeTrap_Spikes | 0 / 0.526 / -0 |
| Mimic Chest | MimicChest_Jaw | -0 / 2.01 / 1.488 |
| Mimic Chest | MimicChest_Jaw_Glow | -0 / 2.01 / 1.488 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Iron Gate | Portcullis | slide | -0 / 1 / 0 | 0 to 7.495 studs |
| Spike Trap | Spikes | slide | -0 / -1 / 0 | 0 to 2.302 studs |
| Mimic Chest | Jaw | swing | -1 / 0 / 0 | -65 to 19 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
