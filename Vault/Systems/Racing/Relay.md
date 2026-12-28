---
tags: ["server", "racing", "module"]
summary: "Enforce baton order, checkpoint splits and handoffs between verified teammates."
---
# Relay

Enforce baton order, checkpoint splits and handoffs between verified teammates.

Resolve both runners from Player instances. Check that both are inside the exchange area and call pass once per leg.

**Dependencies**  [[Guard]]

## Interface

- `Relay.new(order, now)`
- `Relay.pass(s, from, to, atGate, now, minimum)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.Relay)
local s = M.new({ 4, 7, 6 }, 10)
assert(not M.pass(s, 4, 6, true, 22, 1) and not M.pass(s, 4, 7, true, 11, 2))
assert(M.pass(s, 4, 7, true, 22, 1) and M.pass(s, 7, 6, true, 28, 1))
assert(M.pass(s, 6, nil, true, 34, 1) and s.finish == 24 and s.splits[2] == 6)
assert(not M.pass(s, 6, nil, true, 35, 1))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[DriftScore]] · [[KartSession]] · [[PitCrew]] · [[RaceGate]] · [[RaceTimer]] · [[TimeTrial]]
