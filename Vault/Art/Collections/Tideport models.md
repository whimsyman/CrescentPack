---
tags: ["assets", "models", "collection"]
summary: "Painted cutters, canvas and brass on the warm-water coast. Line up the flat deck edges every eight studs. The channel mark has two genuine cages, and the Fresnel lamp rotates separately."
---
# Tideport models

Painted cutters, canvas and brass on the warm-water coast. Line up the flat deck edges every eight studs. The channel mark has two genuine cages, and the Fresnel lamp rotates separately.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Pier | 3,864 | 7.947 × 3.516 × 7.982 studs | box |
| Dock Railing | 2,700 | 8.005 × 3.414 × 0.875 studs | box |
| Ferry | 6,766 | 11.418 × 17.548 × 23.11 studs | By mesh |
| Rowboat | 4,104 | 5.269 × 2.768 × 11.144 studs | By mesh |
| Channel Buoy | 1,328 | 3.06 × 5.967 × 3.06 studs | hull |
| Lighthouse | 9,812 | 13.596 × 30.895 × 14.388 studs | By mesh |
| Anchor | 1,008 | 4.604 × 5.162 × 0.671 studs | hull |
| Life Ring | 856 | 3.571 × 3.571 × 0.684 studs | none |
| Fish Basket | 2,508 | 2.532 × 3.208 × 2.506 studs | hull |
| Palm | 2,512 | 11.55 × 12.689 × 9.33 studs | By mesh |
| Treasure Map | 2,056 | 5.072 × 0.769 × 3.382 studs | none |
| Harbour Bell | 2,868 | 5.194 × 6.633 × 2.977 studs | By mesh |
| Beacon Reef | 1,398 | 25.565 × 3.344 × 21.007 studs | fit |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Ferry | Ferry_Deck | -0 / 2.681 / 0.995 |
| Ferry | Ferry_Sail | 0 / 12.796 / -1.139 |
| Ferry | Ferry_Wheel | -0 / 5.162 / 7.12 |
| Rowboat | Rowboat_Seat0 | 0 / 1.544 / -2.187 |
| Rowboat | Rowboat_Seat1 | 0 / 1.544 / 0.367 |
| Rowboat | Rowboat_Seat2 | -0 / 1.544 / 2.992 |
| Rowboat | Rowboat_OarR | 0.886 / 1.795 / 0.085 |
| Rowboat | Rowboat_OarL | -0.886 / 1.795 / 0.085 |
| Lighthouse | Lighthouse_Gallery | 0 / 21.851 / 0.221 |
| Lighthouse | Lighthouse_Beacon | -0 / 25 / 0.221 |
| Lighthouse | Lighthouse_Beacon_Glow | -0 / 25 / 0.221 |
| Palm | Palm_Trunk | 1.509 / 5.058 / 0.345 |
| Harbour Bell | HarbourBell_Bell | 0 / 4.263 / -0 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Lighthouse | Beacon | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Harbour Bell | Bell | swing | -1 / 0 / 0 | -43 to 43 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
