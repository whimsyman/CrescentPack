---
tags: ["assets", "models", "collection"]
summary: "Floating obstacle course made of eight-stud tiles. A checkered finish, mint checkpoint, orange launcher, red hazards and blue safe landings use consistent shapes as well as color."
---
# Updraft models

Floating obstacle course made of eight-stud tiles. A checkered finish, mint checkpoint, orange launcher, red hazards and blue safe landings use consistent shapes as well as color.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Start Tile | 608 | 8 × 1.54 × 8 studs | box |
| Safe Tile | 492 | 8 × 1.56 × 8 studs | box |
| Boost Tile | 424 | 8 × 1.563 × 8 studs | box |
| Finish Tile | 1,460 | 8 × 1.563 × 8 studs | box |
| Shatter Tile | 668 | 8 × 1.565 × 8 studs | box |
| Save Beacon | 892 | 6.22 × 7.802 × 6.22 studs | hull |
| Bounce Spring | 1,274 | 4.873 × 4.238 × 4.873 studs | box |
| Spin Hazard | 1,404 | 16.456 × 2.57 × 2.125 studs | box |
| Laser Gate | 1,312 | 8.313 × 5.884 × 0.947 studs | none |
| Wind Fan | 916 | 6.336 × 2.319 × 6.336 studs | hull |
| Time Token | 648 | 2.45 × 2.45 × 0.638 studs | none |
| Hoop | 704 | 8.488 × 8.488 × 1.071 studs | none |
| Spike Field | 632 | 8 × 3.183 × 8 studs | box |
| Balance Rail | 396 | 1.466 × 1.153 × 11.988 studs | box |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Bounce Spring | BounceSpring_Cap | 0 / 3.521 / -0 |
| Spin Hazard | SpinHazard_Bar | 0 / 1.82 / -0 |
| Laser Gate | LaserGate_Bottom_Glow | 0 / 1.7 / -0 |
| Laser Gate | LaserGate_Top_Glow | 0 / 3.661 / -0 |
| Wind Fan | WindFan_Fan | 0 / 1.861 / -0 |
| Wind Fan | WindFan_Fan_Glow | 0 / 1.861 / -0 |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
