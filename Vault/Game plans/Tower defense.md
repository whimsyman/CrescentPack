---
tags: ["guide","tower","defense","waves","enemies","targeting","upgrades"]
summary: "Represent each enemy by distance along a known route so the server can evaluate targeting without physical crowding."
---
# Tower defense

Represent each enemy by distance along a known route so the server can evaluate targeting without physical crowding.

Open [[TowerBattery]] for the integrated example. Run bounded server volleys with independent cooldowns and fresh target selection after each hit.

## Route and waves
Start with a two-bend polyline and visible entrance and exit. Derive positions from [[Waypoints]]. Limit scheduled and active enemies using [[WaveDirector]]. Resolve one exit or death per enemy, including a projectile landing at the finish.
## Placement and aim
Use [[BuildGrid]] to reserve footprints outside the route. Validate the tower owner and purchase before placement. Use [[TowerTarget]] for a consistent priority and stable tie break. Animate the turret locally from its authored pivot. Apply upgrades and sell refunds through [[TowerUpgrades]].
## Tests
Run an entire wave with no towers. Drop a long frame at an intermission. Sell during a firing cycle. End the wave only after the last outstanding arrival and enemy have been resolved.

See [[Moving parts]], [[Performance budgets]] and [[Game plans]].
