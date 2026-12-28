---
tags: ["guide","balance","wallet","rewards","trading","transactions"]
summary: "Track currency and item changes through a full play session before setting upgrade prices."
---
# Economy audit

Track currency and item changes through a full play session before setting upgrade prices.

## Ledger exercise
Start with a known bag and wallet. Record each source, sink and trade as a signed delta. Track items consumed, converted and created. End balance should equal the opening value plus accepted changes. On failure compare both balances and nested tables to the original.
## Edges
Fill the last inventory slot, then attempt a bundled reward. Spend the last coin from two callbacks. Deliver the same order twice. Trade while a participant disconnects. A single-profile operation can replace a whole record. Two independently saved player records require a recoverable transfer protocol. Keep direct player trading closed until that protocol handles interruptions.
## Tune
Measure time to the first meaningful purchase at the low, typical and high earning rates. Include travel and UI time. A richer player should still have a decision. Check for profitable buy and sell cycles after applying event bonuses and rounding.

See [[Rewards]], [[StoreOrders]], [[Barter]] and [[Shop]].
