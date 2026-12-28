---
tags: ["guide","low-poly","modeling","feedback","silhouettes","hinge","pivot","detail","collision"]
summary: "Review the closed shape, two useful poses and the return to rest before approving a prop."
---
# Reading a model in motion

Review the closed shape, two useful poses and the return to rest before approving a prop.

## Read the silhouette

Use a small front, rear and three-quarter view. A roof needs a continuous ridge and readable overhangs on both ends. A box lid needs a stable seam with matching end caps. Check for a light leak against a bright background and for a merged outline against a dark one. Move the camera below eye level. An accidental opening in the back often stays hidden in a hero view.

## Inspect the assembly

Pick a moving group in the 3D viewer. Check the first movement, half the travel and the extreme. The axis should pass through the physical hinge or run along the guide rails. Glass, trim and small fasteners should move together with the piece that carries them. For a door with a handle, turn the handle once when shut and again when open. For a chest, look along the pin. A lid can clear at both endpoints and still sweep through the rear panel.

Use [[Moving parts]] to repeat the check in game. If an attached piece orbits the wrong center, correct its pivot in the source before adding more animation. Rebuild and check the imported model at the smallest and largest intended scale.

## Repair one defect at a time

1. Name the asset, view, pose and offending surfaces.
2. Fix the support, scale or moving root before changing color.
3. Render from the same view, then rotate behind the repaired part.
4. Compare the collision path with the visual opening in an actual playtest.

Use [[Cabin roof fit]], [[Chest hinge fit]], [[Collision design]] and [[Studio playtest]].
