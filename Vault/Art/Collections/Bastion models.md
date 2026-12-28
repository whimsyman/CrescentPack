---
tags: ["assets", "models", "collection"]
summary: "Cairnwatch. Rune-lit defenses in slate, aged bronze, enamel and cold glass. Use a four-stud socket for the base and leave room for the head to turn. Aim is mounted on Turn. moving hinge slide Turn Aim"
---
# Bastion models

Cairnwatch. Rune-lit defenses in slate, aged bronze, enamel and cold glass. Use a four-stud socket for the base and leave room for the head to turn. Aim is mounted on Turn. moving hinge slide Turn Aim

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Harbor Cannon | 3,788 | 3.982 × 4.471 × 4.491 studs | none |
| Twin Flare | 4,212 | 3.982 × 4.355 × 4.325 studs | none |
| Lobber | 3,156 | 3.982 × 5.565 × 4.28 studs | none |
| Frost Needle | 2,092 | 3.982 × 5.341 × 3.982 studs | none |
| Sky Radar | 3,656 | 3.982 × 5.476 × 4.493 studs | none |
| Storm Coil | 3,700 | 3.982 × 5.838 × 3.982 studs | none |
| Signal Mine | 1,188 | 2.958 × 1.242 × 2.71 studs | none |
| Repair Relay | 2,860 | 3.982 × 5.46 × 3.982 studs | none |
| Lane Wall | 2,116 | 7.136 × 3.422 × 1.796 studs | box |
| Power Core | 3,108 | 3.982 × 5.641 × 3.982 studs | By mesh |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Harbor Cannon | HarborCannon_Turn | 0 / 1.118 / -0 |
| Harbor Cannon | HarborCannon_Aim | 0 / 3.118 / -0 |
| Harbor Cannon | HarborCannon_Aim_Glow | 0 / 3.118 / -0 |
| Twin Flare | TwinFlare_Turn | 0 / 1.118 / -0 |
| Twin Flare | TwinFlare_Aim | 0 / 3.118 / -0 |
| Twin Flare | TwinFlare_Aim_Glow | 0 / 3.118 / -0 |
| Lobber | Lobber_Turn | 0 / 1.118 / -0 |
| Lobber | Lobber_Aim | 0 / 3.242 / -0 |
| Frost Needle | FrostNeedle_Turn | 0 / 2.529 / -0 |
| Frost Needle | FrostNeedle_Turn_Glow | 0 / 2.529 / -0 |
| Sky Radar | SkyRadar_Turn | 0 / 1.118 / -0 |
| Sky Radar | SkyRadar_Aim | 0 / 3.348 / -0 |
| Sky Radar | SkyRadar_Aim_Glow | 0 / 3.348 / -0 |
| Signal Mine | SignalMine_Button | 0 / 1.01 / -0 |
| Signal Mine | SignalMine_Button_Glow | 0 / 1.01 / -0 |
| Repair Relay | RepairRelay_Turn | 0 / 3.943 / -0 |
| Repair Relay | RepairRelay_Turn_Glow | 0 / 3.943 / -0 |
| Power Core | PowerCore_Core | 0 / 2.181 / -0 |
| Power Core | PowerCore_Core_Glow | 0 / 2.181 / -0 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Harbor Cannon | Turn | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Harbor Cannon | Aim | swing | 1 / -0 / -0 | -11 to 27 degrees |
| Twin Flare | Turn | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Twin Flare | Aim | swing | 1 / -0 / -0 | -8 to 19 degrees |
| Lobber | Turn | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Lobber | Aim | swing | 1 / -0 / -0 | -33 to 22 degrees |
| Frost Needle | Turn | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Sky Radar | Turn | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Sky Radar | Aim | swing | 1 / -0 / -0 | -12 to 21 degrees |
| Signal Mine | Button | slide | -0 / -1 / 0 | 0 to 0.111 studs |
| Repair Relay | Turn | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Power Core | Core | swing | -0 / 1 / 0 | 0 to 360 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
