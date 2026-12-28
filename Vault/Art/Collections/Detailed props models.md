---
tags: ["assets", "models", "collection"]
summary: "Use a detailed prop for close interaction. Inspect baked normals and roughness under the lighting used in your place."
---
# Detailed props models

Use a detailed prop for close interaction. Inspect baked normals and roughness under the lighting used in your place.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Greatsword | 7,182 | 2.8395 × 7.9 × 0.7 studs | none |
| Oak Tree | 9,170 | 7.2326 × 10.7065 × 5.9733 studs | hull |
| Pet Dragon | 6,392 | 2.5657 × 2.7658 × 2.4811 studs | none |
| Plasma Blaster | 8,148 | 5.055 × 2.23 × 0.9761 studs | none |
| Street Lantern | 3,954 | 2.388 × 6.7357 × 1.58 studs | hull |
| Treasure Chest | 9,336 | 4.9587 × 2.902 × 2.9928 studs | hull |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Greatsword | greatsword_Glow | 0 / 1.548 / -0 |
| Greatsword | greatsword | 0 / 1.548 / -0 |
| Pet Dragon | WingL | -0.28 / 1.332 / 0.12 |
| Pet Dragon | WingR | 0.28 / 1.332 / 0.12 |
| Plasma Blaster | Trigger | -0.517 / 1.02 / 0.098 |
| Plasma Blaster | plasma_blaster_Glow | -0.993 / 0.534 / 0.098 |
| Plasma Blaster | plasma_blaster | -0.993 / 0.534 / 0.098 |
| Street Lantern | Lamp_Glow | -0.754 / 5.976 / 0.002 |
| Street Lantern | Lamp | -0.754 / 5.976 / 0.002 |
| Treasure Chest | Lid | -0 / 1.8 / 1.284 |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
