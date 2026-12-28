---
tags: ["assets", "models", "collection"]
summary: "Use the smaller flat-shaded versions of the detailed props for repeated objects. Compare silhouettes from the play camera."
---
# Faceted props models

Use the smaller flat-shaded versions of the detailed props for repeated objects. Compare silhouettes from the play camera.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Greatsword | 4,760 | 2.364 × 7.015 × 0.887 studs | none |
| Oak Tree | 6,206 | 12.755 × 11.214 × 10.804 studs | By mesh |
| Pet Dragon | 4,108 | 4.269 × 3.314 × 3.797 studs | none |
| Plasma Blaster | 6,340 | 5.016 × 2.269 × 0.973 studs | none |
| Street Lantern | 3,088 | 3.23 × 7.99 × 1.346 studs | By mesh |
| Treasure Chest | 8,572 | 4.828 × 2.886 × 3.138 studs | hull |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Oak Tree | oak_tree_Trunk | 0 / 0 / -0 |
| Pet Dragon | pet_dragon_Port | 0.557 / 1.189 / 0.219 |
| Pet Dragon | pet_dragon_Starboard | -0.557 / 1.189 / 0.219 |
| Plasma Blaster | plasma_blaster_Cell_Glow | 1.139 / 0.734 / 0 |
| Plasma Blaster | plasma_blaster_Cell | 1.139 / 0.734 / 0 |
| Street Lantern | street_lantern_Post | 0 / 0 / -0 |
| Street Lantern | street_lantern_Lantern | -1.891 / 6.885 / -0 |
| Street Lantern | street_lantern_Lantern_Glass | -1.891 / 6.885 / -0 |
| Street Lantern | street_lantern_Lantern_Glow | -1.891 / 6.885 / -0 |
| Treasure Chest | treasure_chest_Lid | -0 / 1.733 / 1.465 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Pet Dragon | Port | swing | 0 / -0 / -1 | -16 to 18 degrees |
| Pet Dragon | Starboard | swing | -0 / 0 / 1 | -16 to 18 degrees |
| Plasma Blaster | Cell | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Street Lantern | Lantern | swing | 0 / -0 / -1 | -17 to 17 degrees |
| Treasure Chest | Lid | swing | -1 / 0 / 0 | -108 to 0 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
