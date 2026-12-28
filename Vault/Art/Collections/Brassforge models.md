---
tags: ["assets", "models", "collection"]
summary: "An adventurer's forge and equipment family. Blades face up for grip placement. Use lightweight box colliders on furniture and leave weapon meshes non-collidable."
---
# Brassforge models

An adventurer's forge and equipment family. Blades face up for grip placement. Use lightweight box colliders on furniture and leave weapon meshes non-collidable.

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| River Sword | 868 | 2.295 × 5.47 × 0.691 studs | none |
| Guard Shield | 712 | 3.114 × 3.709 × 1.424 studs | none |
| Ore Hammer | 1,116 | 2.781 × 4.42 × 1.372 studs | none |
| Ember Axe | 1,072 | 3.082 × 4.894 × 0.643 studs | none |
| Star Staff | 1,344 | 2.126 × 7.3 × 1.01 studs | none |
| Scout Bow | 756 | 1.218 × 5.906 × 0.519 studs | none |
| Fletching | 164 | 0.456 × 3.899 × 0.434 studs | none |
| Forge Anvil | 852 | 3.796 × 3.692 × 2.511 studs | hull |
| Smelter | 1,572 | 4.528 × 5.218 × 4.671 studs | hull |
| Ore Crate | 1,126 | 3.121 × 2.182 × 2.556 studs | box |
| Weapon Rack | 1,224 | 5.882 × 6.604 × 2.034 studs | box |
| Forge Helm | 536 | 4 × 2.674 × 2.503 studs | none |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| River Sword | RiverSword_Handle | -0 / 0.92 / 0.086 |
| Guard Shield | GuardShield_Handle | -0 / 1.831 / 0.592 |
| Ore Hammer | OreHammer_Handle | -0 / 0.92 / 0.044 |
| Ore Hammer | OreHammer_Handle_Glow | -0 / 0.92 / 0.044 |
| Ember Axe | EmberAxe_Handle | -0 / 0.92 / 0.062 |
| Ember Axe | EmberAxe_Handle_Glow | -0 / 0.92 / 0.062 |
| Star Staff | StarStaff_Handle | 0 / 1.186 / -0 |
| Scout Bow | ScoutBow_Handle | -0.026 / 2.953 / -0 |
| Weapon Rack | WeaponRack_Blade1 | 1.65 / 2.875 / 0.287 |
| Weapon Rack | WeaponRack_Blade2 | -0 / 2.875 / 0.287 |
| Weapon Rack | WeaponRack_Blade3 | -1.65 / 2.875 / 0.287 |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
