---
tags: ["assets", "models", "collection"]
summary: "Honeyfield. Farm plots and fences on a six-stud grid. Plant twice or harvest the carrot row. The mill has an open workshop and four balanced linen sails turning around a common shaft."
---
# Honeyfield models

Honeyfield. Farm plots and fences on a six-stud grid. Plant twice or harvest the carrot row. The mill has an open workshop and four balanced linen sails turning around a common shaft.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Tilled Bed | 1,300 | 5.993 × 0.89 × 5.993 studs | By mesh |
| Sprouts | 1,660 | 5.993 × 1.45 × 5.993 studs | By mesh |
| Carrot Row | 2,956 | 5.993 × 2.288 × 5.993 studs | By mesh |
| Pumpkin | 532 | 2.878 × 2.475 × 2.562 studs | none |
| Seed Packet | 1,152 | 1.824 × 2.426 × 0.53 studs | none |
| Watering Can | 1,854 | 5.54 × 3 × 2.45 studs | none |
| Scarecrow | 2,266 | 6.292 × 7.366 × 2.874 studs | none |
| Farm Fence | 736 | 5.972 × 3.284 × 0.713 studs | box |
| Swing Gate | 2,272 | 5.972 × 3.357 × 0.682 studs | By mesh |
| Trim Hedge | 1,524 | 6.316 × 2.968 × 2.382 studs | box |
| Hay Cart | 3,868 | 5.297 × 5.44 × 10.364 studs | By mesh |
| Harvest Mill | 12,256 | 16.209 × 24.471 × 16.009 studs | By mesh |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Tilled Bed | TilledBed_Plot | -0 / 0.245 / -0 |
| Sprouts | Sprouts_Plot | -0 / 0.245 / -0 |
| Carrot Row | CarrotRow_Plot | -0 / 0.245 / -0 |
| Swing Gate | SwingGate_PegA | 2.623 / 1.679 / -0.005 |
| Swing Gate | SwingGate_PegB | -2.722 / 1.679 / 0.045 |
| Swing Gate | SwingGate_Gate | 2.369 / 0.122 / -0.232 |
| Hay Cart | HayCart_WheelA | 2.282 / 1.625 / 2.32 |
| Hay Cart | HayCart_WheelB | -2.282 / 1.625 / 2.32 |
| Hay Cart | HayCart_Bed | -0 / 1.819 / 2.32 |
| Hay Cart | HayCart_Bundle0 | -0 / 2.847 / 1.182 |
| Hay Cart | HayCart_Bundle1 | -0 / 2.849 / 3.473 |
| Hay Cart | HayCart_Bundle2 | -0.141 / 4.491 / 2.432 |
| Harvest Mill | HarvestMill_Floor | -0 / 0.213 / 1.347 |
| Harvest Mill | HarvestMill_Wall1 | -4.218 / 4.054 / -2.871 |
| Harvest Mill | HarvestMill_Wall2 | -5.965 / 4.054 / 1.347 |
| Harvest Mill | HarvestMill_Wall3 | -4.218 / 4.054 / 5.564 |
| Harvest Mill | HarvestMill_Wall4 | -0 / 4.054 / 7.311 |
| Harvest Mill | HarvestMill_Wall5 | 4.218 / 4.054 / 5.564 |
| Harvest Mill | HarvestMill_Wall6 | 5.965 / 4.054 / 1.347 |
| Harvest Mill | HarvestMill_Wall7 | 4.218 / 4.054 / -2.871 |
| Harvest Mill | HarvestMill_LeftDoor | 2.249 / 0.441 / -5.861 |
| Harvest Mill | HarvestMill_RightDoor | -2.249 / 0.441 / -5.861 |
| Harvest Mill | HarvestMill_Millstones | -0.312 / 1.198 / 4.036 |
| Harvest Mill | HarvestMill_Deck | -0 / 7.777 / 1.347 |
| Harvest Mill | HarvestMill_Sails | 0 / 16.366 / -6.301 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Swing Gate | Gate | swing | -0 / 1 / 0 | -98 to 0 degrees |
| Harvest Mill | LeftDoor | swing | -0 / 1 / 0 | 0 to 119 degrees |
| Harvest Mill | RightDoor | swing | -0 / 1 / 0 | -119 to 0 degrees |
| Harvest Mill | Sails | swing | -0 / 0 / 1 | 0 to 360 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
