---
tags: ["server", "combat", "module"]
summary: "Consume a timed sequence of validated actions once for a combo or animation cancel."
aliases: ["Input Buffer"]
---
# InputBuffer

Consume a timed sequence of validated actions once for a combo or animation cancel.

Use a server clock with a fixed action vocabulary. Check movement, cooldowns and damage separately.

**Dependencies**  [[Guard]]

## Interface

- `Buffer.new(actions, window, max)`
- `api:put(id, now)`
- `api:take(keys, now)`

## Executable example

Run this from a test module next to the server modules. It uses the same fixtures and assertions as the packaged spec.

```luau
local M = require(script.Parent.InputBuffer)
local b = M.new({ a = true, b = true }, 0.5, 3)
assert(b:put("a", 0) and not b:put("c", 0) and b:put("b", 0.35))
assert(b:take({ "a", "b" }, 0.4) and not b:take({ "b" }, 0.4))
assert(b:put("b", 0.51) and not b:take({ "b" }, 1.3))
```

## Related

[[Server modules]] · [[Testing game logic]] · [[AssistCredit]] · [[BallisticArc]] · [[BossPhases]] · [[ChargeCast]] · [[ComboChain]] · [[Cooldowns]]
