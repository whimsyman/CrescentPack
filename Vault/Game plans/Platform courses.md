---
tags: ["guide","obby","jump","platforms","checkpoints","respawn"]
summary: "Teach a movement rule on a safe landing before asking the player to use it over a gap."
---
# Platform courses

Teach a movement rule on a safe landing before asking the player to use it over a gap.

## Build three jumps
Start with a fixed ledge, then a [[MovingPlatform]], then a small group of [[CollapseTiles]]. Put [[Checkpoints]] on stable ground and ensure the spawn faces the next decision. Use [[AirJump]] to tune a brief forgiveness window and bounded midair jumps.
## Recovery
Track best unlocked stage separately from the selected respawn. Reset movement state on death. Use one server timebase for the moving deck and communicate its phase to clients. Present a strong edge or change of motion before a tile falls.
## Test
Run late and early jumps on touch. Die during a platform reversal. Return to an older checkpoint and verify the best unlock survives. Watch the next player reach an already armed tile.

See [[Route testing]], [[Device input]] and [[Game plans]].
