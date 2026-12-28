---
tags: ["guide","optimization","microprofiler","memory","cpu","gpu","mobile","stutter"]
summary: "Set a frame-time budget for a specific device and scene, then measure the busiest repeatable moment."
---
# Performance budgets

Set a frame-time budget for a specific device and scene, then measure the busiest repeatable moment.

## Baseline
A 60 FPS goal allows about 16.7 ms per frame and 30 FPS allows about 33.3 ms. Record camera, device, quality level, player count and action. Collect typical and slow frames over repeated passes. Separate the cold asset load from sustained play.
## Isolate
- Hide overlapping transparencies to test pixel cost.
- Pause NPC decisions but leave movement on to test script work.
- Reduce collision proxies while retaining visuals to test physics.
- Repeat spawn and cleanup ten times to look for rising memory and connection counts.

Change one factor per capture. Use MicroProfiler timings with a label around the suspected workload. Compare against the exact same route. Avoid drawing a device conclusion from an editor-only capture.
## Fix
Batch small updates, schedule bounded queues, reuse common surfaces and retire off-screen decoration. Preserve gameplay signals when reducing effects. Confirm the low-end device has an acceptable result at the worst encounter.

See [[InterestGrid]], [[WorkBudget]], [[Cleanup]] and [[Visual effects]].
