---
tags: ["guide","security","remoteevent","server","client","payload","rate-limit"]
summary: "Treat a RemoteEvent as a request for a single action. The server decides the result."
---
# Remote validation

Treat a RemoteEvent as a request for a single action. The server decides the result.

## Contract
The first callback argument identifies the sender. Resolve their current character, round and profile on the server. A shop request needs an item key, bounded quantity and request number. Resolve price, balance, location, ownership and stock locally. Reject unknown keys, non-finite numbers, nested junk and values outside the action's range before costly work.
## Order
1. Charge the per-actor rate budget, including for invalid attempts.
2. Validate the payload shape and expected sequence. [[ActionRouter]] uses consecutive numbers. Return the next expected number so an honest client can recover from a rejection.
3. Read the current revision. Apply the rule without yielding between validation and the in-memory change. For durable actions use [[Persistent profiles]].
4. Respond with the accepted revision and the state the player can see. Never echo a caller-supplied reward to peers.

Router success means the request reached the handler. Inspect the handler result for gameplay failure. Clear actor state on leave. Exercise duplicates, wrong owners and an action during respawn.

See [[RateLimit]], [[Guard]], [[Shop]] and [[Multiplayer tests]].
