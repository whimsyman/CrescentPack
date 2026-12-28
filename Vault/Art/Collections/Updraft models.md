---
tags: ["assets", "models", "collection"]
summary: "Windstairs. Floating terrace pieces with worn limestone edges, malachite, copper and latticework. Eight-stud grid. Keep the walking surface clean, with a distinct inset symbol per action and red only on hazards."
---
# Updraft models

Windstairs. Floating terrace pieces with worn limestone edges, malachite, copper and latticework. Eight-stud grid. Keep the walking surface clean, with a distinct inset symbol per action and red only on hazards.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Start Tile | 3,104 | 7.986 × 1.551 × 7.986 studs | box |
| Safe Tile | 3,352 | 7.986 × 1.541 × 7.986 studs | box |
| Boost Tile | 3,040 | 7.986 × 1.553 × 7.986 studs | box |
| Finish Tile | 4,332 | 7.986 × 1.552 × 7.986 studs | box |
| Shatter Tile | 3,344 | 7.986 × 1.538 × 7.986 studs | By mesh |
| Save Beacon | 1,992 | 6.425 × 8.621 × 6.404 studs | hull |
| Bounce Spring | 2,372 | 5.468 × 4.018 × 5.458 studs | By mesh |
| Spin Hazard | 2,360 | 17.011 × 2.963 × 2.324 studs | By mesh |
| Laser Gate | 2,272 | 8.288 × 6.842 × 1.24 studs | none |
| Wind Fan | 2,032 | 6.538 × 2.451 × 6.528 studs | By mesh |
| Time Token | 1,348 | 2.402 × 3.006 × 0.744 studs | By mesh |
| Hoop | 2,324 | 14.487 × 9.748 × 1.178 studs | none |
| Spike Field | 6,424 | 7.986 × 3.832 × 7.986 studs | By mesh |
| Balance Rail | 840 | 1.849 × 1.51 × 11.933 studs | box |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Shatter Tile | ShatterTile_Edge1 | 0.348 / 0.769 / -3.596 |
| Shatter Tile | ShatterTile_Edge2 | -3.596 / 0.769 / -0.348 |
| Shatter Tile | ShatterTile_Edge3 | -0.348 / 0.769 / 3.596 |
| Shatter Tile | ShatterTile_Edge4 | 3.596 / 0.769 / 0.348 |
| Shatter Tile | ShatterTile_Shard1 | 0 / 1.053 / -0 |
| Shatter Tile | ShatterTile_Shard2 | 0 / 1.053 / -0 |
| Shatter Tile | ShatterTile_Shard3 | 0 / 1.053 / -0 |
| Shatter Tile | ShatterTile_Shard4 | 0 / 1.053 / -0 |
| Bounce Spring | BounceSpring_Cap | 0 / 3.527 / -0 |
| Bounce Spring | BounceSpring_Cap_Glow | 0 / 3.527 / -0 |
| Spin Hazard | SpinHazard_Bar | 0 / 1.911 / -0 |
| Spin Hazard | SpinHazard_Bar_Glow | 0 / 1.911 / -0 |
| Laser Gate | LaserGate_Bottom_Glow | 0 / 1.738 / -0 |
| Laser Gate | LaserGate_Bottom | 0 / 1.738 / -0 |
| Laser Gate | LaserGate_Top_Glow | 0 / 4.026 / -0 |
| Laser Gate | LaserGate_Top | 0 / 4.026 / -0 |
| Wind Fan | WindFan_Fan | 0 / 1.917 / -0 |
| Wind Fan | WindFan_Fan_Glow | 0 / 1.917 / -0 |
| Time Token | TimeToken_Hour | 0 / 1.201 / -0.209 |
| Time Token | TimeToken_Minute | 0 / 1.201 / -0.294 |
| Spike Field | SpikeField_Spikes | 0 / 0.172 / -0 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Shatter Tile | Shard1 | slide | -0 / -1 / 0 | 0 to 8 studs |
| Shatter Tile | Shard2 | slide | -0 / -1 / 0 | 0 to 8 studs |
| Shatter Tile | Shard3 | slide | -0 / -1 / 0 | 0 to 8 studs |
| Shatter Tile | Shard4 | slide | -0 / -1 / 0 | 0 to 8 studs |
| Bounce Spring | Cap | slide | -0 / 1 / 0 | 0 to 1.218 studs |
| Spin Hazard | Bar | swing | -0 / 1 / 0 | 0 to 360 degrees |
| Laser Gate | Bottom | slide | -0 / 1 / 0 | 0 to 0.762 studs |
| Laser Gate | Top | slide | -0 / 1 / 0 | 0 to 0.901 studs |
| Wind Fan | Fan | swing | -0 / 1 / 0 | -360 to 0 degrees |
| Time Token | Hour | swing | -0 / 0 / 1 | 0 to 360 degrees |
| Time Token | Minute | swing | -0 / 0 / 1 | 0 to 360 degrees |
| Spike Field | Spikes | slide | -0 / -1 / 0 | 0 to 1.768 studs |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
