---
tags: ["guide","pivot","hinge","wheel","rig","transform","attachment","blender"]
summary: "Store an explicit rest transform for every hinge, rotating assembly and sliding panel."
---
# Moving parts

Store an explicit rest transform for every hinge, rotating assembly and sliding panel.

## Layout
Keep fixed pieces separate from the moving assembly. Name the axis, anchor and moving mesh. Place a hinge on the knuckle line, a wheel at the axle center and a grip where the fingers close. Export in the same frame as the fitted geometry. Preserve the sidecar when copying the GLB.
## Motion
For a point in parent coordinates subtract the pivot, rotate the offset and add the pivot back. Apply the parent's transform once. Evaluate each frame from the rest pose and elapsed time. Incremental rotation of the last frame introduces drift and makes resetting difficult.
## Verify
Mark rest, halfway and end. Sweep in smaller increments around the narrowest opening. Trigger a cancel and a reset from mid-motion. On a repeated cycle compare the returned pose to the rest pose. Check in Studio after scaling or changing an import orientation.

See [[Chest hinge fit]], [[PropMotion]], [[Collision design]] and [[Cabin roof fit]].
