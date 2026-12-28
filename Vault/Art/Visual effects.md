---
tags: ["guide","vfx","particles","emitter","impact","trail","flash","overdraw"]
summary: "Give each effect a dominant shape, a readable direction and a definite end."
---
# Visual effects

Give each effect a dominant shape, a readable direction and a definite end.

## Draw the sequence
Set the contact frame. For a ground hit, sketch a narrow leading edge, a broken expanding ring and a few chips moving out and down. Let the chips survive the ring. Leave a quiet center around the target. A held charge needs a smaller silhouette than the release.
## Budget the screen
Stack the effect from four players at a narrow doorway. Screen coverage and transparency overlap matter alongside particle count. Shorten large soft cards first. Keep the main direction or hazard boundary visible in the cheaper version. Compare against snow, dark rock and the sky.
## Cleanup
Bind lifetime to the longest actual layer, including delayed emitters. Cancel callbacks on despawn. Pool only after every emitter, tint and attachment is reset. Verify that interrupting a charge leaves no active trail, light or loop.

See [[Particle textures]], [[Timed actions]], [[Performance budgets]] and [[Combat telegraphs]].
