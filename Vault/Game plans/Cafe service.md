---
tags: ["guide","restaurant","cooking","cafe","orders","timing","recipe","simulation","kitchen"]
summary: "Give two players a shared counter, a timed hotplate and an order that changes visibly as they cook."
---
# Cafe service

Give two players a shared counter, a timed hotplate and an order that changes visibly as they cook.

## Stage the work

Use [[Fitted rooms]] for the café counter. Mark pickup, preparation, hotplate and service surfaces with distinct silhouettes. Keep the hotplate timer visible while facing the pickup spot. Introduce a single recipe that finishes after four heat units and burns at seven.

## Share the station

Validate the order, inventory, character and distance on the server. Start a [[KitchenStation]] with an owner and a short occupancy limit. At heat one, two elapsed seconds contribute two units. Switching to heat two for the next second brings the dish to four. Turning the heat off stops progression but keeps the occupancy deadline.

Sample progress from the server timeline. Use separate visible states for raw, ready and burned. Ramp the sizzle with a short attack, play one ready cue and remove smoke on cleanup. If the cook disconnects, release the exact ticket and resolve reserved ingredients according to the game's policy.

## Serve once

Bind the completed dish to its order and table. Check that the table still belongs to the correct party. A stale ticket should never deliver a new customer's food. Commit the result and pay the kitchen once. Do not let an already awarded plate be served again.

Test a second cook changing the temperature, two nearly simultaneous plate attempts, burnt food, a diner leaving and an abandoned cold pan. Read [[Restaurant shift]], [[WorkOrders]] and [[Crowded encounters]].
