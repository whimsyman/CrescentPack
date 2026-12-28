---
tags: ["guide","multiplayer","latency","client","server","replication","playtest"]
summary: "Exercise transitions with two independent clients and a server observer."
---
# Multiplayer tests

Exercise transitions with two independent clients and a server observer.

## Race for one item
Stand both players within reach. Submit two claims before either client displays an answer. Exactly one profile should change. Both clients should converge on one owner. Disconnect the winner during the return trip and observe the cleanup policy.
## Late arrival
Join during an existing round. Rebuild the UI from a snapshot containing phase, version and remaining time. Delay an earlier event and verify it cannot move the state backward. Force a gap and request one bounded resync.
## Isolation
Open a private inventory on client A. Client B should receive public appearance changes only. Respawn A and repeat once. Inspect listener counts, temporary models and per-player server tables after both clients leave.

See [[SnapshotStream]], [[ActionRouter]], [[Cleanup]] and [[Remote validation]].
