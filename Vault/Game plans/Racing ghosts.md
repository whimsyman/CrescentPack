---
tags: ["guide","kart","racing","time-trial","ghost","playback","interpolation","slipstream","drafting"]
summary: "Compare a personal best to a new run without letting a replay compete with live racers."
---
# Racing ghosts

Compare a personal best to a new run without letting a replay compete with live racers.

## Record the run

Start [[GhostRun]] at elapsed time zero with a server-verified position. Choose the maximum samples from route duration and capture cadence. Use elapsed seconds and yaw degrees. Stop recording on an invalid jump, missed interval or respawn. A valid-looking trajectory cannot replace ordered gates, minimum times and eligibility.

Use [[KartSession]] or [[RaceTimer]] for results. Finalize a clean record only after the finish. The returned replay function is for the current process. If saving records between sessions, persist a bounded, versioned copy of trusted samples, never a function. Check the map revision when loading.

## Show the comparison

Drive a non-colliding visual copy on the viewing client. Interpolate using the run clock, hide it before the start and retire it after the duration. Test a rotation from 359 degrees to 1 degree. Keep the visual distinct from a live vehicle at corners and at the finish camera.

## Add a drafting lane

For live opponents only, calculate follower coordinates in the leader's frame. Supply positive following distance, side displacement, height, direction alignment, clear sight and both speeds to [[Slipstream]]. Pick a single valid leader each tick. Multiply base speed by the result once. Avoid reapplying gain to a speed that already includes it.

## Check

Compare two identical runs at different display rates. Cross beneath a bridge directly below another vehicle. Verify no draft bonus through a wall, from a ghost, from an approaching opponent or from a car stopped at the starting line.

See [[Checkpoint racing]], [[PitCrew]] and [[DriftScore]].
