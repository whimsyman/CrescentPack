---
tags: ["guide","kart","driving","gates","racing","laps","vehicle"]
summary: "Validate a lap by direction, gate order and plausible split times."
---
# Checkpoint racing

Validate a lap by direction, gate order and plausible split times.

Open [[KartSession]] for the integrated example. Interpolate exact gate times between car samples and enforce ordered laps, step bounds and split durations.

## Build the circuit
Put the grid before the first gate. Orient each gate across the road. Make its span just wide enough to include the usable shoulder. Use [[RaceGate]] on successive trusted positions so a fast kart crossing between samples still counts. Submit only the expected crossing to [[RaceTimer]]. Reset the previous position on respawn.
## Add depth
Measure [[DriftScore]] through sustained turns. Stop drift credit in reverse or after a crash. Start [[PitCrew]] work only inside a stationary bay. Save a bounded personal ghost through [[TimeTrial]]. The ghost is visual and cannot trigger gates.
## Regression run
Reverse across the finish, clip the outside of the arch, teleport through a shortcut and leave the pit during service. A normal two-lap run should have one final time and an ordered split for every accepted gate.

See [[Route testing]] and [[Game plans]].
