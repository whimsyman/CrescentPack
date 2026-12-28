---
tags: ["assets", "models", "collection"]
summary: "Daybreak café. Serve on celadon china with brass pinstripes. Glaze, pastry, fondant and cream have different edges. Keep two studs free per dish."
---
# Sugarstreet models

Daybreak café. Serve on celadon china with brass pinstripes. Glaze, pastry, fondant and cream have different edges. Keep two studs free per dish.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Jam Donut | 2,440 | 1.996 × 0.954 × 1.996 studs | none |
| Pancakes | 2,302 | 1.996 × 1.276 × 1.996 studs | none |
| Shortcake | 3,470 | 1.996 × 1.644 × 1.996 studs | none |
| Sundae | 1,560 | 1.384 × 2.386 × 1.337 studs | none |
| Market Burger | 3,712 | 1.996 × 1.914 × 1.996 studs | none |
| Soda Cup | 1,602 | 1.444 × 2.692 × 1.408 studs | none |
| Cocoa Mug | 1,882 | 2.056 × 1.193 × 1.996 studs | none |
| Treat Box | 1,136 | 2.01 × 1.442 × 1.61 studs | By mesh |
| Bistro Stool | 1,320 | 2.032 × 2.37 × 2.032 studs | hull |
| Cafe Table | 1,792 | 4.558 × 3.327 × 4.558 studs | fit |
| Coffee Station | 6,052 | 5.055 × 3.923 × 3.028 studs | By mesh |
| Bakery Board | 3,812 | 3.136 × 4.244 × 2.164 studs | hull |
| Coffee Bar | 7,064 | 14.986 × 10.191 × 10.119 studs | By mesh |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Treat Box | TreatBox_Lid | 0 / 1.061 / -0 |
| Coffee Station | CoffeeStation_Press | -2.033 / 2.696 / 0.064 |
| Coffee Bar | CoffeeBar_Counter | 0 / 1.75 / -2.335 |
| Coffee Bar | CoffeeBar_Wall | -0 / 4.916 / 4.027 |
| Coffee Bar | CoffeeBar_Support0 | 6.614 / 5.016 / -0.118 |
| Coffee Bar | CoffeeBar_Support1 | -6.614 / 5.016 / -0.118 |
| Coffee Bar | CoffeeBar_Roof | -0 / 9.172 / 0.011 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Treat Box | Lid | slide | -0 / 1 / 0 | 0 to 1.709 studs |
| Coffee Station | Press | swing | -1 / 0 / 0 | 0 to 67 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
