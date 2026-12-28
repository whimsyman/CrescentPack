---
tags: ["guide","texture","sprite","flipbook","particle","alpha","padding"]
summary: "Build a sprite for the size it occupies on screen during the busiest frame."
---
# Particle textures

Build a sprite for the size it occupies on screen during the busiest frame.

## Shape
Start from the alpha silhouette. A streak needs a clear forward end. A shock ring needs one confident band with a deliberate gap. A smoke card needs a large mass before edge detail. Leave a transparent perimeter and extend edge color under it to avoid dark filtering fringes.
## Flipbooks
Keep the pivot, margin and optical scale consistent across cells. Step through one frame at a time to check the origin. For a loop compare the final two entries to the first two. Keep neighboring frames from bleeding through at small sizes.
## Review
Test on black, white and the intended surface. Rotate the camera to check for a flat card turning edge-on. Downsample and inspect at play distance. If a ring vanishes, widen the important shape before raising brightness.

See [[Visual effects]] and [[Timed actions]].
