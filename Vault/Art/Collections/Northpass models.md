---
tags: ["assets", "models", "collection"]
summary: "North coast. Weathered cedar, sunlit ochre and fractured slate. Hard folded planes and low winter light give these models their silhouette. Plant the trunks a little below their first root."
---
# Northpass models

North coast. Weathered cedar, sunlit ochre and fractured slate. Hard folded planes and low winter light give these models their silhouette. Plant the trunks a little below their first root.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Wind Pine | 1,702 | 12.434 × 26.82 × 12.813 studs | none |
| Crag Pine | 1,478 | 11.32 × 16.905 × 11.792 studs | none |
| Tarn Spruce | 1,918 | 11.685 × 31.772 × 11.132 studs | none |
| Split Gneiss | 406 | 9.095 × 5.989 × 5.254 studs | hull |
| Granite Bench | 386 | 10.421 × 2.346 × 7.207 studs | hull |
| Tarn Cabin | 8,356 | 19.664 × 19.979 × 25.789 studs | By mesh |
| Log Saw | 928 | 3.952 × 5.273 × 3.339 studs | By mesh |
| Drift Pier | 3,210 | 6.565 × 6.96 × 16.652 studs | By mesh |
| Split Rail | 1,052 | 9.884 × 4.129 × 1.533 studs | none |
| Dry Sedge | 560 | 3.237 × 2.544 × 2.505 studs | none |
| Ash Skiff | 1,240 | 4.088 × 2.468 × 13.437 studs | By mesh |
| Ridge Birch | 2,390 | 9.139 × 18.808 × 8.454 studs | none |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Tarn Cabin | TarnCabin_Foundation | 0 / 0.829 / -0 |
| Tarn Cabin | TarnCabin_Back | -0 / 5.522 / 7.782 |
| Tarn Cabin | TarnCabin_West | 7.796 / 5.598 / 0 |
| Tarn Cabin | TarnCabin_FrontA | 5.042 / 5.538 / -7.773 |
| Tarn Cabin | TarnCabin_East | -7.796 / 5.598 / -0 |
| Tarn Cabin | TarnCabin_FrontB | -5.042 / 5.538 / -7.773 |
| Tarn Cabin | TarnCabin_Lintel | 0 / 9.104 / -7.768 |
| Tarn Cabin | TarnCabin_Door | -2.356 / 1.763 / -7.573 |
| Tarn Cabin | TarnCabin_RailA | 4.743 / 4.127 / -10.602 |
| Tarn Cabin | TarnCabin_RailB | -4.743 / 4.127 / -10.602 |
| Tarn Cabin | TarnCabin_Deck | 0 / 1.391 / -10.721 |
| Tarn Cabin | TarnCabin_Step1 | 0 / 0.274 / -15.493 |
| Tarn Cabin | TarnCabin_Step2 | 0 / 0.536 / -14.703 |
| Tarn Cabin | TarnCabin_Step3 | 0 / 0.798 / -13.913 |
| Tarn Cabin | TarnCabin_Stove | -4.691 / 5.716 / 3.315 |
| Tarn Cabin | TarnCabin_WindowSeat | 6.473 / 2.602 / 3.639 |
| Tarn Cabin | TarnCabin_PorchWood | 4.484 / 2.393 / -9.413 |
| Tarn Cabin | TarnCabin_StoveWood | -2.531 / 2.417 / 2.927 |
| Log Saw | LogSaw_Axe | 0.729 / 2.811 / 0 |
| Drift Pier | DriftPier_Deck | 0.005 / 1.814 / -7.891 |
| Ash Skiff | AshSkiff_OarR | 0.472 / 0.943 / 0 |
| Ash Skiff | AshSkiff_OarL | -0.472 / 0.943 / -0 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Tarn Cabin | Door | swing | -0 / 1 / 0 | -110 to 0 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
