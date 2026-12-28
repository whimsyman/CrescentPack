---
tags: ["guide","building","roof","porch","overhang","clipping","centering","stairs","cabin"]
summary: "Fit a porch below the actual sloping roof and align the entrance along one centerline."
---
# Cabin roof fit

Fit a porch below the actual sloping roof and align the entrance along one centerline.

## Establish the frame
Choose the wall center as X zero. Center the ridge, door, landing and stair run in this frame before applying the world transform. Exclude the chimney, gutter and asymmetric trim from the reference bounds. Compare left and right eave overhang from each wall face.
## Measure the overlap
Project roof undersides and the top of the awning onto the horizontal plane. Intersect their triangles in that plane. On each shared polygon, the height difference is linear, so the minimum occurs at a corner. Include the outermost trim, edge cap and sloping front corners. A negative difference means penetration. No shared footprint means the test has no evidence of a safe gap.
## Fix in order
1. Center the wall and entry before widening the porch.
2. Narrow the awning or lower its high edge until both corners clear the eaves.
3. Check headroom from the highest landing board to the lowest header. Leave space for the intended avatars and the camera.
4. Sweep the door past the posts. Follow the stair tread edges down to level ground. Inspect the reverse side for visible holes or buried rails.

In Crescent's Blender kit, use `check_center`, `check_gap` and `check_swing`. Verify again after export at target scale. See [[Moving parts]] and [[Scene review]].
