---
tags: ["assets", "models", "collection"]
summary: "Windbreak. Suspended basalt shelves above a sea of cloud, with walking surfaces, a rope bridge and an astronomer's shelter. Align island terraces to Z=0 by preserving the model origin."
---
# Sky Island models

Windbreak. Suspended basalt shelves above a sea of cloud, with walking surfaces, a rope bridge and an astronomer's shelter. Align island terraces to Z=0 by preserving the model origin.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Island Large | 2,680 | 52.697 × 20.326 × 44.981 studs | By mesh |
| Island Small | 1,832 | 21.658 × 9.151 × 19.231 studs | By mesh |
| Bridge | 4,604 | 18.826 × 5.559 × 5.63 studs | By mesh |
| Stepping Stones | 640 | 12.223 × 0.922 × 3.418 studs | By mesh |
| Cloud | 600 | 11.836 × 5.348 × 6.214 studs | none |
| Crystal | 1,080 | 3.69 × 5.555 × 3.678 studs | hull |
| Hut | 10,276 | 12.68 × 17.681 × 12.833 studs | By mesh |
| Windgrass | 832 | 4.553 × 1.912 × 1.985 studs | none |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Island Large | Island_Large_Terrace | 0.292 / -1.77 / 0.524 |
| Island Small | Island_Small_Terrace | 0.1 / -0.796 / 0.64 |
| Bridge | Bridge_Plank00 | 8.471 / -0.302 / 0.048 |
| Bridge | Bridge_Plank01 | 7.412 / -0.602 / -0.018 |
| Bridge | Bridge_Plank02 | 6.353 / -0.861 / -0.035 |
| Bridge | Bridge_Plank03 | 5.294 / -1.08 / 0.043 |
| Bridge | Bridge_Plank04 | 4.235 / -1.26 / 0.003 |
| Bridge | Bridge_Plank05 | 3.176 / -1.399 / -0.046 |
| Bridge | Bridge_Plank06 | 2.118 / -1.499 / 0.031 |
| Bridge | Bridge_Plank07 | 1.059 / -1.559 / 0.023 |
| Bridge | Bridge_Plank08 | 0 / -1.579 / -0.048 |
| Bridge | Bridge_Plank09 | -1.059 / -1.559 / 0.012 |
| Bridge | Bridge_Plank10 | -2.118 / -1.499 / 0.039 |
| Bridge | Bridge_Plank11 | -3.176 / -1.399 / -0.041 |
| Bridge | Bridge_Plank12 | -4.235 / -1.26 / -0.009 |
| Bridge | Bridge_Plank13 | -5.294 / -1.08 / 0.047 |
| Bridge | Bridge_Plank14 | -6.353 / -0.861 / -0.026 |
| Bridge | Bridge_Plank15 | -7.412 / -0.602 / -0.028 |
| Bridge | Bridge_Plank16 | -8.471 / -0.302 / 0.046 |
| Stepping Stones | Stepping_Stones_Slab0 | 4.548 / 0.922 / 0.28 |
| Stepping Stones | Stepping_Stones_Slab1 | 1.518 / 0.922 / -0.453 |
| Stepping Stones | Stepping_Stones_Slab2 | -1.655 / 0.922 / 0.09 |
| Stepping Stones | Stepping_Stones_Slab3 | -4.851 / 0.922 / -0.332 |
| Hut | Hut_Foundation | -0 / 0.345 / 0.076 |
| Hut | Hut_Step | 0 / 0.221 / -5.574 |
| Hut | Hut_Wall0 | -3.454 / 4.436 / -3.377 |
| Hut | Hut_Wall1 | -4.718 / 4.436 / -1.188 |
| Hut | Hut_Wall2 | -4.718 / 4.436 / 1.341 |
| Hut | Hut_Wall3 | -3.454 / 4.436 / 3.53 |
| Hut | Hut_Wall4 | -1.264 / 4.436 / 4.794 |
| Hut | Hut_Wall5 | 1.264 / 4.436 / 4.794 |
| Hut | Hut_Wall6 | 3.454 / 4.436 / 3.53 |
| Hut | Hut_Wall7 | 4.718 / 4.436 / 1.341 |
| Hut | Hut_Wall8 | 4.718 / 4.436 / -1.188 |
| Hut | Hut_Wall9 | 3.454 / 4.436 / -3.377 |
| Hut | Hut_Desk | -0.031 / 1.95 / 3.182 |
| Hut | Hut_Orrery | -0 / 16.483 / 0.076 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Hut | Orrery | swing | -0 / 1 / 0 | 0 to 360 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
