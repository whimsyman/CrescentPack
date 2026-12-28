---
tags: ["guide","world","terrain","footpath","road","patrol","NPC","waypoint","coordinates","centerline"]
summary: "Use the centerline in terrain.json as a route in map space, then validate its position against the imported ground."
---
# Trails from the terrain report

Use the centerline in terrain.json as a route in map space, then validate its position against the imported ground.

## Establish the reference frame

Start with `lookout.png` and the overhead preview. Compare the bends with `traversal.png`. A slope estimate says little about doorway height, projectile lines, vehicle steering or clearance around scenery. Each entry in `trails` is a list of XYZ points in studs relative to the map base center. The camera record uses the same frame.

Record the CFrame of the map origin when placing it. A bounding-box center halfway up a mountain is a different reference. For a scaled map, multiply local points by its uniform scale before transforming them. Rotate unit directions without scaling or translating them. If the character floats above the surface, compare the origin with the original base and raycast down at the sampled location.

## Follow one path

Load the numeric arrays from the generated report into trusted configuration. In this example `root` is the recorded map CFrame and `distance` is measured in world studs.

```luau
local guide = TrailGuide.new(report.trails[1])
local p, heading = guide:at(distance / scale)
local worldPoint = root:PointToWorldSpace(Vector3.new(p[1], p[2], p[3]) * scale)
local forward = root:VectorToWorldSpace(Vector3.new(heading[1], heading[2], heading[3]))
```

For a character, compare the returned point to real collision ground and let navigation handle obstacles. For a convoy, use a look-ahead point for steering. For a tower-defense lane, speed and progress belong to the server. At a switchback, restrict `nearest` to the distance range the unit could actually have covered.

## Inspect failures

No paths means the generator found no suitable route or paths were disabled. Check the reported count before indexing. Lower water or relief, increase mesh resolution or place a larger clearing. Rerun with the same seed to compare. A bridge requires its own tested approach at both ends.

See [[Terrain design]], [[TrailGuide]], [[Route testing]], [[Waypoints]] and [[PatrolRoute]].
