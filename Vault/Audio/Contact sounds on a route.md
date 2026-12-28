---
tags: ["guide","sfx","footsteps","ground","contact","stride","variations","movement","footstep","wood","water"]
summary: "Use one contact source per stride and select a take from the surface beneath that foot."
---
# Contact sounds on a route

Use one contact source per stride and select a take from the surface beneath that foot.

## Decide what creates a step

For a clip with left and right contact markers, use those markers. For locomotion without reliable markers, sample horizontal distance between grounded positions with [[SurfaceSteps]]. Choose one method per animation. Reset when the character respawns or teleports. Reject large network corrections before they become a burst of footsteps.

Use a narrow surface test near the landing foot. Exclude the character, the held prop and purely decorative geometry. A mesh may represent several surfaces. Use your own local surface tags or a ground lookup where the physics material cannot distinguish gravel from an inset timber bridge.

## Choose the take

Crescent contains families for carpet, grass, gravel, ice, metal, mud, planks, sand, shallow water, snow and stone. Map the name returned by the module to approved take IDs. Match the take count to the number of usable files. On a single take, vary level gently. At full speed a slightly shorter tail can preserve the sense of foot alternation.

## Test

Walk across a seam, reverse direction, jump and land with the camera close to a wall. A single planted foot should cause one believable sound. Listen at the distance of another player and again with the route crowded. Keep the landing impact distinct from the first walking step.

See [[Sound design]], [[MixEnvelope]], [[CueBudget]] and [[Rig animation]].
