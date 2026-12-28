---
tags: ["assets", "models", "collection"]
summary: "Selene Freight. Ochre enamel with bone white service panels, graphite seals and glassy sea-green lights. All cargo takes a 3.8 stud bay. moving hinge slide Cover"
---
# Orbital models

Selene Freight. Ochre enamel with bone white service panels, graphite seals and glassy sea-green lights. All cargo takes a 3.8 stud bay. moving hinge slide Cover

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Cargo | 2,204 | 3.755 × 2.801 × 2.905 studs | By mesh |
| Fuel Cell | 2,116 | 1.651 × 3.429 × 1.651 studs | hull |
| Reactor | 5,364 | 6.322 × 7.027 × 6.322 studs | By mesh |
| Terminal | 2,916 | 3.678 × 5.775 × 2.731 studs | hull |
| Supply Drone | 6,416 | 6.27 × 1.955 × 5.2 studs | none |
| Belt | 2,688 | 6.089 × 1.792 × 7.99 studs | box |
| Dropper | 3,164 | 8.919 × 9.603 × 4.155 studs | By mesh |
| Shield Post | 1,608 | 2.11 × 6.341 × 2.241 studs | box |
| Jump Pad | 1,340 | 6.88 × 1.008 × 6.88 studs | By mesh |
| Beacon | 1,780 | 4.182 × 7.003 × 3.959 studs | By mesh |
| Med Kit | 1,228 | 2.63 × 2.312 × 1.685 studs | By mesh |
| Rail Cart | 4,500 | 6.229 × 2.723 × 6.585 studs | By mesh |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Cargo | Cargo_Cover | 0 / 2.401 / -0 |
| Reactor | Reactor_Coil | 0 / 3.622 / -0 |
| Reactor | Reactor_Coil_Glow | 0 / 3.622 / -0 |
| Supply Drone | SupplyDrone_FrontR | 2.137 / 0.441 / -1.617 |
| Supply Drone | SupplyDrone_FrontR_Glow | 2.137 / 0.441 / -1.617 |
| Supply Drone | SupplyDrone_RearR | 2.137 / 0.441 / 1.617 |
| Supply Drone | SupplyDrone_RearR_Glow | 2.137 / 0.441 / 1.617 |
| Supply Drone | SupplyDrone_FrontL | -2.137 / 0.441 / -1.617 |
| Supply Drone | SupplyDrone_FrontL_Glow | -2.137 / 0.441 / -1.617 |
| Supply Drone | SupplyDrone_RearL | -2.137 / 0.441 / 1.617 |
| Supply Drone | SupplyDrone_RearL_Glow | -2.137 / 0.441 / 1.617 |
| Dropper | Dropper_Stand0 | 3.488 / 3.398 / 0 |
| Dropper | Dropper_Stand0_Glow | 3.736 / 3.714 / -0.952 |
| Dropper | Dropper_Stand2 | -3.488 / 3.398 / -0 |
| Dropper | Dropper_Stand2_Glow | -3.736 / 3.714 / -0.952 |
| Dropper | Dropper_Header | -0 / 7.632 / -0 |
| Dropper | Dropper_Header_Glow | 1.53 / 7.997 / 0 |
| Dropper | Dropper_Release | 0 / 5.328 / -0 |
| Dropper | Dropper_Release_Glow | 0 / 5.328 / -0 |
| Jump Pad | JumpPad_Launch | 0 / 0.773 / -0 |
| Jump Pad | JumpPad_Launch_Glow | 0 / 0.773 / -0 |
| Beacon | Beacon_Radar | -0 / 2.561 / 0.664 |
| Beacon | Beacon_Radar_Glow | -0 / 2.561 / 0.664 |
| Beacon | Beacon_Radar_2_Glow | -0 / 2.561 / 0.664 |
| Med Kit | MedKit_Handle | -0 / 1.916 / 0.033 |
| Rail Cart | RailCart_FrontR | 2.641 / 0.819 / -1.918 |
| Rail Cart | RailCart_FrontR_Glow | 2.641 / 0.819 / -1.918 |
| Rail Cart | RailCart_RearR | 2.641 / 0.819 / 1.918 |
| Rail Cart | RailCart_RearR_Glow | 2.641 / 0.819 / 1.918 |
| Rail Cart | RailCart_FrontL | -2.641 / 0.819 / -1.918 |
| Rail Cart | RailCart_FrontL_Glow | -2.641 / 0.819 / -1.918 |
| Rail Cart | RailCart_RearL | -2.641 / 0.819 / 1.918 |
| Rail Cart | RailCart_RearL_Glow | -2.641 / 0.819 / 1.918 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Cargo | Cover | slide | -0 / 1 / 0 | 0 to 2.91 studs |
| Reactor | Coil | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Supply Drone | FrontR | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Supply Drone | RearR | swing | -0 / 1 / 0 | -360 to 0 degrees |
| Supply Drone | FrontL | swing | -0 / 1 / 0 | -360 to 0 degrees |
| Supply Drone | RearL | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Dropper | Release | slide | -0 / -1 / 0 | 0 to 0.791 studs |
| Jump Pad | Launch | slide | -0 / 1 / 0 | 0 to 0.422 studs |
| Beacon | Radar | swing | -0 / 1 / 0 | -360 to 0 degrees |
| Med Kit | Handle | swing | -1 / 0 / 0 | 0 to 90 degrees |
| Rail Cart | FrontR | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Rail Cart | RearR | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Rail Cart | FrontL | swing | -1 / 0 / 0 | -360 to 0 degrees |
| Rail Cart | RearL | swing | -1 / 0 / 0 | -360 to 0 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
