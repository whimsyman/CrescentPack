---
tags: ["assets", "models", "collection"]
summary: "Use a detailed prop for close interaction. Inspect baked normals and roughness under the lighting used in your place."
---
# Detailed props models

Use a detailed prop for close interaction. Inspect baked normals and roughness under the lighting used in your place.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Greatsword | 5,228 | 2.364 × 7.015 × 0.887 studs | none |
| Oak Tree | 8,446 | 13.0661 × 11.214 × 11.2303 studs | By mesh |
| Pet Dragon | 4,416 | 4.2685 × 3.3136 × 3.7974 studs | none |
| Plasma Blaster | 6,340 | 5.0162 × 2.269 × 0.973 studs | none |
| Street Lantern | 3,088 | 3.23 × 7.99 × 1.346 studs | By mesh |
| Treasure Chest | 9,852 | 4.84 × 2.9016 × 3.142 studs | hull |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Pet Dragon | Port | 0.557 / 1.189 / 0.219 |
| Pet Dragon | Starboard | -0.557 / 1.189 / 0.219 |
| Plasma Blaster | Cell_Glow | 1.139 / 0.734 / 0 |
| Plasma Blaster | Cell | 1.139 / 0.734 / 0 |
| Street Lantern | Lantern | -1.891 / 6.885 / -0 |
| Street Lantern | Lantern_Glass | -1.891 / 6.885 / -0 |
| Street Lantern | Lantern_Glow | -1.891 / 6.885 / -0 |
| Treasure Chest | Lid | -0 / 1.733 / 1.463 |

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
