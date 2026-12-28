---
tags: ["assets", "models", "collection"]
summary: "Switchback. A touring coupé, a short-tail rally hatch and a tubular kart. The front points down Y. Use separate left and right wheel pivots for visual rotation. Keep driving physics server checked. moving hinge slide FrontRight FrontLeft RearRight RearLeft"
---
# Switchback models

Switchback. A touring coupé, a short-tail rally hatch and a tubular kart. The front points down Y. Use separate left and right wheel pivots for visual rotation. Keep driving physics server checked. moving hinge slide FrontRight FrontLeft RearRight RearLeft

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Sprinter | 9,356 | 6.499 × 3.562 × 11.338 studs | By mesh |
| Rally Sport | 9,988 | 6.653 × 4.613 × 10.637 studs | By mesh |
| Kart | 5,676 | 5.895 × 3.245 × 7.261 studs | By mesh |
| Finish Gate | 4,180 | 20.897 × 11.603 × 3.996 studs | By mesh |
| Start Lights | 4,080 | 20.897 × 11.603 × 4.118 studs | By mesh |
| Hairpin Sign | 952 | 7.292 × 5.339 × 1.468 studs | box |
| Road Cone | 672 | 2.171 × 2.529 × 2.171 studs | none |
| Tire Wall | 3,360 | 6.574 × 2.6 × 2.23 studs | box |
| Barrier | 1,176 | 7.11 × 2.411 × 1.665 studs | box |
| Speed Strip | 1,100 | 6.938 × 0.413 × 6.998 studs | box |
| Cup | 1,116 | 4.621 × 3.587 × 3.157 studs | none |
| Pit Stop | 1,760 | 4.518 × 5.216 × 2.266 studs | hull |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Sprinter | Sprinter_FrontRight | 2.584 / 1.026 / -3.228 |
| Sprinter | Sprinter_FrontLeft | -2.584 / 1.026 / -3.228 |
| Sprinter | Sprinter_RearRight | 2.584 / 1.026 / 3.518 |
| Sprinter | Sprinter_RearLeft | -2.584 / 1.026 / 3.518 |
| Rally Sport | RallySport_FrontRight | 2.621 / 1.112 / -2.735 |
| Rally Sport | RallySport_FrontLeft | -2.621 / 1.112 / -2.735 |
| Rally Sport | RallySport_RearRight | 2.621 / 1.112 / 3.25 |
| Rally Sport | RallySport_RearLeft | -2.621 / 1.112 / 3.25 |
| Kart | Kart_Steer | 0 / 2.516 / -0.846 |
| Kart | Kart_FrontRight | 2.311 / 0.803 / -2.04 |
| Kart | Kart_FrontLeft | -2.311 / 0.803 / -2.04 |
| Kart | Kart_RearRight | 2.311 / 0.803 / 2.335 |
| Kart | Kart_RearLeft | -2.311 / 0.803 / 2.335 |
| Finish Gate | FinishGate_Pylon0 | 8.779 / 5.291 / 0 |
| Finish Gate | FinishGate_Pylon2 | -8.779 / 5.291 / -0 |
| Start Lights | StartLights_Pylon0 | 8.779 / 5.291 / 0.061 |
| Start Lights | StartLights_Pylon2 | -8.779 / 5.291 / 0.061 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Sprinter | FrontRight | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Sprinter | FrontLeft | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Sprinter | RearRight | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Sprinter | RearLeft | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Rally Sport | FrontRight | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Rally Sport | FrontLeft | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Rally Sport | RearRight | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Rally Sport | RearLeft | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Kart | Steer | swing | -0 / 0.656 / 0.755 | -63 to 63 degrees |
| Kart | FrontRight | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Kart | FrontLeft | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Kart | RearRight | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Kart | RearLeft | swing | -1 / 0 / 0 | -360 to 0 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
