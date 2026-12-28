---
tags: ["assets", "models", "collection"]
summary: "Calder Works. Powder-coated steel and brass on a six-stud grid. The load line is 1.12, each ramp rises three studs. All tools use a common 2.41 × 2.2 × 2.1 parcel gauge."
---
# Assembly models

Calder Works. Powder-coated steel and brass on a six-stud grid. The load line is 1.12, each ramp rises three studs. All tools use a common 2.41 × 2.2 × 2.1 parcel gauge.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Roller Belt | 1,296 | 5.994 × 1.3 × 5.981 studs | By mesh |
| Conveyor Lift | 1,608 | 5.994 × 4.238 × 5.972 studs | fit |
| Scanner | 3,504 | 5.994 × 6.117 × 5.981 studs | By mesh |
| Scrap Dropper | 3,456 | 5.994 × 6.449 × 5.981 studs | By mesh |
| Collector | 2,428 | 5.994 × 5.167 × 5.981 studs | By mesh |
| Heavy Press | 4,444 | 5.994 × 8.65 × 5.981 studs | By mesh |
| Factory Switch | 1,160 | 4.372 × 1.009 × 4.262 studs | By mesh |
| Parcel | 660 | 2.283 × 1.872 × 2.121 studs | box |
| Battery Cell | 1,752 | 1.354 × 2.27 × 1.32 studs | none |
| Steam Pipe | 1,496 | 5.988 × 2.986 × 2.088 studs | By mesh |
| Vent Box | 1,116 | 5.97 × 3.334 × 2.603 studs | By mesh |
| Stop Pedestal | 1,344 | 2.156 × 3.995 × 2.032 studs | By mesh |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Roller Belt | RollerBelt_Bed | 0 / 0.65 / -0 |
| Scanner | Scanner_Bed | 0 / 0.65 / -0 |
| Scanner | Scanner_Pier0 | 2.57 / 3.262 / 0 |
| Scanner | Scanner_Pier2 | -2.57 / 3.262 / -0 |
| Scanner | Scanner_Reader | 0 / 4.631 / -0.991 |
| Scanner | Scanner_Reader_Glow | 0 / 4.631 / -0.991 |
| Scrap Dropper | ScrapDropper_Bed | 0 / 0.65 / -0 |
| Scrap Dropper | ScrapDropper_Pier0 | 2.57 / 3.519 / 0 |
| Scrap Dropper | ScrapDropper_Pier2 | -2.57 / 3.519 / -0 |
| Scrap Dropper | ScrapDropper_Gate | 0 / 4.162 / -0.691 |
| Scrap Dropper | ScrapDropper_Gate_Glow | 0 / 4.162 / -0.691 |
| Scrap Dropper | ScrapDropper_GateBack | -0 / 4.162 / 0.691 |
| Scrap Dropper | ScrapDropper_GateBack_Glow | -0 / 4.162 / 0.691 |
| Collector | Collector_Bed | 0 / 0.65 / -0 |
| Collector | Collector_Return | 0 / 4.011 / -1.691 |
| Collector | Collector_Return_Glow | 0 / 4.011 / -1.691 |
| Heavy Press | HeavyPress_Bed | 0 / 0.65 / -0 |
| Heavy Press | HeavyPress_Pier0 | 2.57 / 3.439 / 0 |
| Heavy Press | HeavyPress_Pier2 | -2.57 / 3.439 / -0 |
| Heavy Press | HeavyPress_Piston | 0 / 4.324 / -0 |
| Factory Switch | FactorySwitch_Press | 0 / 0.69 / -0 |
| Factory Switch | FactorySwitch_Press_Glow | 0 / 0.69 / -0 |
| Steam Pipe | SteamPipe_Valve | 0 / 2.84 / -0 |
| Vent Box | VentBox_FanR | 1.279 / 1.654 / -1.121 |
| Vent Box | VentBox_FanL | -1.279 / 1.654 / -1.121 |
| Stop Pedestal | StopPedestal_Stop | -0 / 3.76 / 0.024 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Scanner | Reader | slide | -0 / 0 / 1 | 0 to 1.982 studs |
| Scrap Dropper | Gate | slide | -0 / 0 / -1 | 0 to 1.411 studs |
| Scrap Dropper | GateBack | slide | -0 / 0 / 1 | 0 to 1.411 studs |
| Collector | Return | swing | -1 / 0 / 0 | 0 to 85 degrees |
| Heavy Press | Piston | slide | -0 / -1 / 0 | 0 to 2.422 studs |
| Factory Switch | Press | slide | -0 / -1 / 0 | 0 to 0.096 studs |
| Steam Pipe | Valve | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Vent Box | FanR | swing | -0 / 0 / 1 | -360 to 0 degrees |
| Vent Box | FanL | swing | -0 / 0 / 1 | 0 to 360 degrees |
| Stop Pedestal | Stop | slide | -0 / -1 / 0 | 0 to 0.166 studs |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
