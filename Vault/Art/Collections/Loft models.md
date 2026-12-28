---
tags: ["assets", "models", "collection"]
summary: "A furnished mid-century loft. Low slung walnut, sculpted upholstery and warm brass. The desk drawer and wardrobe doors have working stops."
---
# Loft models

A furnished mid-century loft. Low slung walnut, sculpted upholstery and warm brass. The desk drawer and wardrobe doors have working stops.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Cove Sofa | 3,652 | 9.228 × 3.761 × 3.993 studs | fit |
| Reading Chair | 1,128 | 3.363 × 3.822 × 3.506 studs | fit |
| Oak Desk | 1,152 | 6.918 × 3.17 × 3.435 studs | By mesh |
| Work Station | 2,596 | 3.856 × 2.889 × 2.503 studs | none |
| Blossom Bed | 3,092 | 6.127 × 3.957 × 8.485 studs | box |
| Floor Light | 1,126 | 2.856 × 6.337 × 2.856 studs | none |
| Parlour Plant | 2,052 | 3.367 × 6.043 × 3.389 studs | none |
| Coffee Table | 1,224 | 4.903 × 3.678 × 2.777 studs | fit |
| Frame Tv | 1,428 | 6.91 × 4.264 × 1.591 studs | box |
| Bookcase | 5,780 | 4.761 × 7.107 × 2.144 studs | box |
| Hazel Wardrobe | 4,516 | 5.287 × 7.137 × 3.402 studs | By mesh |
| Sun Clock | 3,040 | 3.652 × 3.652 × 0.728 studs | none |
| Swivel Chair | 1,176 | 2.51 × 3.872 × 2.797 studs | By mesh |
| Nightstand | 1,020 | 2.416 × 2.441 × 2.096 studs | By mesh |
| Reading Lamp | 678 | 0.984 × 1.73 × 1.398 studs | none |
| Loft Shell | 1,408 | 29.078 × 10.476 × 19.051 studs | By mesh |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Oak Desk | OakDesk_Drawer | -1.991 / 2.379 / -1.418 |
| Floor Light | FloorLight_Pull | -0.731 / 4.908 / -0.307 |
| Hazel Wardrobe | HazelWardrobe_DoorA | 2.353 / 3.805 / -1.318 |
| Hazel Wardrobe | HazelWardrobe_DoorB | -2.353 / 3.805 / -1.318 |
| Sun Clock | SunClock_Minute | 0 / 1.826 / -0.19 |
| Sun Clock | SunClock_Hour | 0 / 1.826 / -0.287 |
| Swivel Chair | SwivelChair_Swivel | 0.109 / 1.286 / -0.079 |
| Nightstand | Nightstand_Drawer | 0 / 1.841 / -0.74 |
| Loft Shell | LoftShell_Floor | -0 / 0.25 / -0 |
| Loft Shell | LoftShell_RearWall | -0 / 5.484 / 9.341 |
| Loft Shell | LoftShell_SideWall | 14.36 / 5.479 / 2.016 |
| Loft Shell | LoftShell_Rug | 4.651 / 0.537 / -1.476 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Oak Desk | Drawer | slide | -0 / 0 / -1 | 0 to 1.986 studs |
| Floor Light | Pull | slide | -0 / -1 / 0 | 0 to 0.17 studs |
| Hazel Wardrobe | DoorA | swing | -0 / 1 / 0 | -106 to 0 degrees |
| Hazel Wardrobe | DoorB | swing | -0 / 1 / 0 | 0 to 106 degrees |
| Sun Clock | Minute | swing | -0 / 0 / 1 | 0 to 360 degrees |
| Sun Clock | Hour | swing | -0 / 0 / 1 | 0 to 360 degrees |
| Swivel Chair | Swivel | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Nightstand | Drawer | slide | -0 / 0 / -1 | 0 to 1.019 studs |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
