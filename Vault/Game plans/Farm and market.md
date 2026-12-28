---
tags: ["guide","farming","planting","harvest","crops","sale","shop","simulator"]
summary: "Connect a timed harvest to a visible bag and a server-priced market order."
---
# Farm and market

Connect a timed harvest to a visible bag and a server-priced market order.

Open [[FarmMarket]] for the integrated example. Plant, water, harvest and sell through one profile without losing a crop when storage is full.

## First crop
Start with a plot, a crop definition and one seed. Use [[PlotClaims]] to validate ownership. Let [[Farming]] advance the crop from server timestamps. Resolve watering once per permitted action. Show the next growth stage from remaining time without asking the server every frame.
## Harvest and sale
Stage the bag increase through [[Inventory]] and clear the crop together on success. If the bag is full, keep it ready. At the stall use [[StoreOrders]] with the server's price table and the next sale number. Persist the returned bag, money and watermark as one replacement.
## Test
Disconnect just before the harvest. Sell part of a stack and replay the same sale from an old UI. Open [[Shop]] and verify it sees the new balance.

See [[Persistent profiles]] and [[Game plans]].
