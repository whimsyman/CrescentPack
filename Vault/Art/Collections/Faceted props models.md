---
tags: ["assets", "models", "collection"]
summary: "Use the smaller flat-shaded versions of the detailed props for repeated objects. Compare silhouettes from the play camera."
---
# Faceted props models

Use the smaller flat-shaded versions of the detailed props for repeated objects. Compare silhouettes from the play camera.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Greatsword | 2,184 | 2.816 × 7.9 × 0.7 studs | none |
| Oak Tree | 1,076 | 6.963 × 10.576 × 5.759 studs | hull |
| Pet Dragon | 2,822 | 2.564 × 2.747 × 2.479 studs | none |
| Plasma Blaster | 3,692 | 5.055 × 2.23 × 0.975 studs | none |
| Street Lantern | 1,952 | 2.384 × 6.728 × 1.602 studs | hull |
| Treasure Chest | 6,172 | 4.828 × 2.878 × 3.092 studs | hull |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Greatsword | greatsword_Handle | 0 / 1.548 / -0 |
| Greatsword | greatsword_Handle_Glow | 0 / 1.548 / -0 |
| Pet Dragon | pet_dragon_WingR | 0.28 / 1.313 / 0.122 |
| Pet Dragon | pet_dragon_WingL | -0.28 / 1.313 / 0.122 |
| Plasma Blaster | plasma_blaster_Handle | -0.993 / 0.534 / 0.098 |
| Plasma Blaster | plasma_blaster_Handle_Glow | -0.993 / 0.534 / 0.098 |
| Plasma Blaster | plasma_blaster_Trigger | -0.517 / 1.02 / 0.098 |
| Street Lantern | street_lantern_Lamp | -0.752 / 5.968 / 0.002 |
| Street Lantern | street_lantern_Lamp_Glass | -0.752 / 5.968 / 0.002 |
| Street Lantern | street_lantern_Lamp_Glow | -0.752 / 5.968 / 0.002 |
| Treasure Chest | treasure_chest_Lid | -0 / 1.733 / 1.442 |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
