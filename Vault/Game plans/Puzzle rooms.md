---
tags: ["guide","puzzle","cooperative","circuit","sliding","tiles","memory"]
summary: "Generate a solvable state and keep a reproducible sequence of moves."
---
# Puzzle rooms

Generate a solvable state and keep a reproducible sequence of moves.

## Build
Pick one rule. Use [[Circuit]] to connect reciprocal pipe sockets, [[LightsPuzzle]] for cross toggles, [[TileSlide]] for legal sliding moves or [[PairMemory]] for hidden pairs. Establish a solved layout first. Scramble through reversible legal operations and reject the solved starting state.
## Co-op
Keep a board revision and accept moves only against the current revision. Show a selected cell immediately. Update the shared board after server acceptance. If two people rotate the same tile, resync the loser and preserve their focus. Mark the completion before opening the physical door.
## Tests
Reverse the scramble, submit an out-of-bounds tile and reconnect after a partial solution. Verify one exit and one award even when several players finish together.

See [[SnapshotStream]], [[Remote validation]] and [[Game plans]].
