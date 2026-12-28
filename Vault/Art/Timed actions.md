---
tags: ["guide","cue","animation","marker","hit","timing","sfx","vfx","abilities","synchronization"]
summary: "Use the visible contact pose as the shared reference frame for animation, sound and particles."
---
# Timed actions

Use the visible contact pose as the shared reference frame for animation, sound and particles.

## Example
A hammer reaches the plate at 0.32 seconds. At 30 frames per second the nearest frame is 10, about 0.333 seconds. A sound whose first clear energy arrives another 25 ms later will feel different from a short click. Compare the rendered impact and onset before moving the animation.
## Wire
Create a named marker at the chosen frame. Match case and bind before playback. Put the effect origin on the tool head or contact surface. Decide whether each marker occurrence should replay. Disconnect the previous binding before a second play. A separate, validated server action owns damage, rewards and cooldowns.
## Test
Play at the authored speed, then vary playback speed. Observe immediate cancellation, repeated markers and a second client joining during the action. Inspect the rendered onset for every take. Check that one accepted event produces one contact and one cleanup.

See [[Sound design]], [[Visual effects]], [[Rig animation]] and [[Combat telegraphs]].
