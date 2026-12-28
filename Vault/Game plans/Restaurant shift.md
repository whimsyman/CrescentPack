---
tags: ["guide","restaurant","cooking","co-op","order","queue","service"]
summary: "Turn one diner order into a shared sequence of visible station tasks."
---
# Restaurant shift

Turn one diner order into a shared sequence of visible station tasks.

## Seat and prepare
Assign the smallest suitable free table using [[RestaurantQueue]]. Store the party ID, order, deadlines and status together. Create one [[WorkOrders]] job per dish with a specific station sequence. Share station progress through a small versioned snapshot. A late player can then join without replaying each cut and pour.
## Serve
Verify the active order, table, dish and server-measured interaction distance. Transition to served once. Use a separate settlement step to distribute rewards. Free the table on departure and cancel unfinished tasks.
## Test
Have two cooks carry the last dish to the same table. Let diners leave during preparation. Start a new party at that table and reject stale orders.

See [[Rewards]], [[SnapshotStream]] and [[Game plans]].
