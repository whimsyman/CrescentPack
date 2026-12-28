---
tags: ["assets", "models", "collection"]
summary: "Closed-circuit racer. Chunky tires on a shared 5.3-stud track, color-blocked safety barriers and a sixteen-stud gate. Build a drivable chassis separately with raycasts and visual wheel pivots."
---
# Switchback models

Closed-circuit racer. Chunky tires on a shared 5.3-stud track, color-blocked safety barriers and a sixteen-stud gate. Build a drivable chassis separately with raycasts and visual wheel pivots.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Sprinter | 2,888 | 5.948 × 3.197 × 8.357 studs | hull |
| Rally Sport | 3,632 | 5.948 × 3.533 × 8.408 studs | hull |
| Kart | 2,504 | 5.274 × 2.898 × 6.31 studs | hull |
| Finish Gate | 1,276 | 17.828 × 11.081 × 2.744 studs | fit |
| Start Lights | 1,448 | 17.828 × 11.081 × 2.744 studs | fit |
| Hairpin Sign | 380 | 6.052 × 4.688 × 0.917 studs | box |
| Road Cone | 272 | 2.177 × 2.907 × 2.177 studs | none |
| Tire Wall | 2,880 | 5.918 × 2.412 × 1.908 studs | box |
| Barrier | 352 | 6.002 × 2.856 × 2.432 studs | box |
| Speed Strip | 336 | 8.002 × 0.566 × 7.994 studs | box |
| Cup | 716 | 3.502 × 3.12 × 2.225 studs | none |
| Pit Stop | 464 | 4.877 × 5.777 × 2.158 studs | hull |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Sprinter | Sprinter_FrontRight | 2.38 / 0.837 / -2.514 |
| Sprinter | Sprinter_RearRight | 2.38 / 0.837 / 2.549 |
| Sprinter | Sprinter_FrontLeft | -2.38 / 0.837 / -2.514 |
| Sprinter | Sprinter_RearLeft | -2.38 / 0.837 / 2.549 |
| Rally Sport | RallySport_FrontRight | 2.38 / 1.007 / -2.488 |
| Rally Sport | RallySport_RearRight | 2.38 / 1.007 / 2.574 |
| Rally Sport | RallySport_FrontLeft | -2.38 / 1.007 / -2.488 |
| Rally Sport | RallySport_RearLeft | -2.38 / 1.007 / 2.574 |
| Kart | Kart_FrontRight | 2.043 / 0.715 / -1.789 |
| Kart | Kart_RearRight | 2.043 / 0.715 / 1.921 |
| Kart | Kart_FrontLeft | -2.043 / 0.715 / -1.789 |
| Kart | Kart_RearLeft | -2.043 / 0.715 / 1.921 |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
