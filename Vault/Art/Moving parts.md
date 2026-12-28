---
tags: ["guide","pivot","hinge","wheel","rig","transform","attachment","blender"]
summary: "Store an explicit rest transform for every hinge, rotating assembly and sliding panel."
---
# Moving parts

Store an explicit rest transform for every hinge, rotating assembly and sliding panel.

## Layout
Keep fixed pieces separate from the moving assembly. Name the axis, anchor and moving mesh. Place a hinge on the knuckle line, a wheel at the axle center and a grip where the fingers close. Export in the same frame as the fitted geometry. The motion survives in a standalone GLB. Keep models.json too when moving a kit so per-part collision settings follow the geometry.
## Motion
For a point in parent coordinates subtract the pivot, rotate the offset and add the pivot back. Apply the parent's transform once. Evaluate each frame from the rest pose and elapsed time. Incremental rotation of the last frame introduces drift and makes resetting difficult.
## Mounted controls

A group with the MotionParent attribute follows a separate moving pivot. On a fitted Cairnwatch tower, bind Mechanism to the full model. Set `rig:set("Turn",45)` and `rig:to("Aim",0.5)`. Changing Turn again keeps the current tilt. Test both controls at the ends of their ranges. Do not apply another chassis rotation to the Aim part. The model may be uniformly scaled or moved as a unit. Set the visual heading from a server-validated target. A visual rotation does not authorize a hit.

## Fit and control a door
Import through Crescent to fit the pivots, then clone the fitted house. Bind its outer Model, which has a WorldPivot and no PrimaryPart. The child Door model has the hinge as its pivot. Its solid, glass and glowing members all turn together.

```luau
local Mechanism = require(script.Parent.Mechanism)
local rig, count = Mechanism.bind(house)
local low, high, kind = rig:range("Door")
assert(count > 0 and kind == "swing")
assert(rig:to("Door", 1))
assert(rig:to("Door", 0))
```

Use positive progress from closed to open on either hinge orientation. For a two-sided jaw use minus one to reach its negative stop. For an exact pose, call `rig:set("Door", if high == 0 then low else high)` in degrees, or pass a distance in unscaled studs for a slide. Read the returned boolean. An out-of-range target leaves the pose alone. Repeat from an absolute value after moving or scaling the house. Run these tests against the fitted clone. Drive a gameplay door from one validated server state and keep purely decorative movement local.
## Verify
Mark rest, halfway and end. Sweep in smaller increments around the narrowest opening. Trigger a cancel and a reset from mid-motion. On a repeated cycle compare the returned pose to the rest pose. Check in Studio after scaling or changing an import orientation.

See [[Chest hinge fit]], [[PropMotion]], [[Collision design]] and [[Cabin roof fit]].
