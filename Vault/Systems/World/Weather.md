---
tags: ["server", "world", "module"]
summary: "Resolve deterministic weather cycles and smooth transitions from a shared epoch."
---
# Weather

Resolve deterministic weather cycles and smooth transitions from a shared epoch.

Use server time and send the schedule once. Apply client lighting changes locally and reserve gameplay modifiers for the server.

**Dependencies**  [[Guard]]

## Interface

- `W.schedule(rows, epoch)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Weather)
local sample = M.schedule({ { id = "sun", duration = 10, fade = 2 }, { id = "rain", duration = 5 } }, 0)
local a, b, f = sample(9)
assert(a == "sun" and b == "rain" and f == 0.5)
assert(sample(10) == "rain" and sample(15) == "sun")
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DayNight]] · [[DungeonKeys]] · [[Expedition]] · [[InterestGrid]] · [[Maze]] · [[PropMotion]]
