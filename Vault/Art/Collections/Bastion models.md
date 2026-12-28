---
tags: ["assets", "models", "collection"]
summary: "Bolt-together defenses on four-stud pads. Yaw the head around the center, pitch the barrels around the axle, and use a separate server footprint for path checks. The beam colors mark each tower role."
---
# Bastion models

Bolt-together defenses on four-stud pads. Yaw the head around the center, pitch the barrels around the axle, and use a separate server footprint for path checks. The beam colors mark each tower role.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Harbor Cannon | 2,268 | 3.696 × 3.115 × 4.285 studs | none |
| Twin Flare | 2,912 | 3.696 × 3.019 × 4.258 studs | none |
| Lobber | 2,228 | 3.696 × 4.189 × 3.772 studs | none |
| Frost Needle | 1,380 | 3.696 × 4.535 × 3.696 studs | none |
| Sky Radar | 1,840 | 3.696 × 4.383 × 4.157 studs | none |
| Storm Coil | 1,856 | 3.696 × 4.905 × 3.696 studs | none |
| Signal Mine | 544 | 2.858 × 0.953 × 2.858 studs | none |
| Repair Relay | 1,132 | 3.696 × 4.365 × 3.696 studs | none |
| Lane Wall | 580 | 5.42 × 2.418 × 1.614 studs | box |
| Power Core | 1,236 | 3.696 × 5.518 × 3.696 studs | fit |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Harbor Cannon | HarborCannon_Turn | 0 / 1.04 / -0 |
| Harbor Cannon | HarborCannon_Aim | 0 / 2.21 / -0 |
| Harbor Cannon | HarborCannon_Aim_Glow | 0 / 2.21 / -0 |
| Twin Flare | TwinFlare_Turn | 0 / 1.04 / -0 |
| Twin Flare | TwinFlare_Aim | 0 / 2.21 / -0 |
| Twin Flare | TwinFlare_Aim_Glow | 0 / 2.21 / -0 |
| Lobber | Lobber_Turn | 0 / 1.04 / -0 |
| Lobber | Lobber_Aim | 0 / 2.21 / -0 |
| Frost Needle | FrostNeedle_Turn | 0 / 1.04 / -0 |
| Frost Needle | FrostNeedle_Turn_Glow | 0 / 1.04 / -0 |
| Sky Radar | SkyRadar_Turn | 0 / 1.04 / -0 |
| Sky Radar | SkyRadar_Aim | 0 / 2.21 / -0 |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
