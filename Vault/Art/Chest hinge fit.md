---
tags: ["guide","chest","hinge","lid","pivot","model","clipping","swing","animation"]
summary: "Fit a curved chest lid, brace the hinge and test its full arc after import."
---
# Chest hinge fit

A lid that looks closed from the front can still cut through the rear frame. Test from the back, with the lid open, and from the side with the hinge on screen.

![Rear hinge alignment](../../Assets/Guides/ChestRear.png)

## Fit the timber to the bands

Draw the front-to-back profile once in the side plane. Use the same angular samples for the outside, inner wall, end panels and hoops. Build each board between neighboring samples. A rectangular plank touching the top of a curve can show through the iron at either end. Give the wood thickness along the profile and seat the bands slightly into it. Chamfer only enough to catch light.

The two ends should use reflected coordinates. Measure the X center of the lock and lid against the base, with all modifiers applied. When surfaces meet along one plane, trim the smaller panel or step it back to prevent flicker.

## A hinge that moves

Split the fixed back leaves and outer barrels from the moving center knuckles. Put both center knuckles on one axis. Keep the lid rail, hoops, clasp and lock backing in the same moving mesh. Put the origin at the barrel centerline before export.

| Variant | Moving node | Pivot in the local import frame | Triangles |
| --- | --- | --- | ---: |
| Faceted | treasure_chest_Lid | 0, 1.733, 1.4649 | 8,572 |
| Soft | treasure_chest_Lid | 0, 1.733, 1.463 | 9,132 |
| Detailed | Lid | 0, 1.733, 1.463 | 9,852 |

These are studs at original scale. Use the pivot from the sidecar when adding an asset. If the importer recenters the assembly, recover the parent frame before applying the motion. Do not treat the pivot coordinates as a world position.

![Open chest and lining](../../Assets/Guides/ChestOpen.png)

## Reproduce the check

Check an anchored, fitted clone first. Its stored direction is negative X and the open stop is −108 degrees. In the import frame this turns the lid through +108 degrees around local X. Use the normalized control to let [[Mechanism]] choose the right stop.

```luau
local Mechanism = require(script.Parent.Mechanism)
local rig = Mechanism.bind(chest)
assert(rig:to("Lid", 0.5))
assert(rig:to("Lid", 1))
assert(rig:reset())
```

![Rear hinge leaves during the lift](../../Assets/Guides/ChestLift.png)

Use [[PropMotion]] for an automatic cycle. On a fitted chest, call `rig:at(0)` for the closed pose, `rig:at(2.13)` for the full 108-degree lift and `rig:at(4.26)` to return to rest. A legacy loose part without motion attributes uses a 71-degree fallback. Rotate from rest on every sample. Keep visual geometry separate from any simple collision proxy used by the game.

The reference meshes were reimported from their GLBs and sampled every half degree from closed through 108 degrees, giving 217 poses per style. No lid triangles crossed the base at those samples. Sampling can miss very narrow collisions. Try smaller steps around the knuckles if the material thickness or pivot changes. Check the imported orientation again in Studio. A useful failure case is to move the barrel inward by 0.023 studs and inspect the rail as the lid begins to rise.

Bind [[Sound · Chest Open]] to the catch and time the reward to the opening. The server must still validate distance, ownership and whether the reward has already been claimed.

See [[Moving parts]], [[Collision design]], [[Faceted props models]] and [[Detailed props models]].