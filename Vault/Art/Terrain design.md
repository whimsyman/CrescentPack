---
tags: ["guide","terrain","heightmap","low-poly","realistic","biome","spawn","traversal"]
summary: "Choose terrain from the way a player moves between the start, first decision and destination."
---
# Terrain design

Choose terrain from the way a player moves between the start, first decision and destination.

## Choose the form
A valley and a fjord naturally reveal a route around the next bend. A mesa needs a readable ascent. Branching deltas and islands benefit from bridges or a tested boat route. For a race, block turns and a recovery shoulder before committing to the surrounding cliffs.
## Keep scale measurable
Divide path length by observed movement speed for a first travel estimate. Measure the actual climb and detours in play. Build a broad spawn shelf with at least two visible landmarks. Preserve the bank shape when changing the water level. Start with low-poly for cut planes or realistic for a smoother surface.
## Read the outputs
The mesh, heightmap and material map serve different workflows. Import one ground representation at a time. A mesh water surface needs separate swim behavior if required. Compare the suggested ground coordinate with center reachability. A valid spawn point cannot rescue an unreachable objective.
## Iterate
Lock seed and width while adjusting height. Then tune water and spawn radius one variable at a time. Inspect [[Route testing]] after every terrain edit. See [[Lighting a valley]], [[Collision design]] and [[Studio import]].
