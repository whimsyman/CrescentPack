---
tags: ["guide","survival","harvesting","extraction","weather","resources"]
summary: "Give each trip a visible resource tradeoff and a reachable way home."
---
# Survival expedition

Give each trip a visible resource tradeoff and a reachable way home.

Open [[DailyMissions]] for the integrated example. Rotate a daily objective list at a configurable reset hour and settle all matching quest steps atomically.

## Outbound
Pick a safe camp and a visible landmark. Use [[DayNight]] and [[Weather]] to change one gameplay variable at a time. Calculate hunger and hydration from elapsed time with [[Survival]]. Mark a resource site so the first player can estimate return cost before committing.
## Return
Use [[ResourceNode]] to resolve contested harvests. Reserve inventory space before granting a final break reward. Let extraction bank the carried items once. Store a trip ID to reject a repeated settlement after reconnect.
## Tests
Return with barely enough supplies. Change weather during a long update. Harvest the last node with two players and try to bank after a knockout. Check that travel remains possible after terrain dressing.

See [[Inventory]], [[Route testing]] and [[Game plans]].
