---
tags: ["guide","procedural","dungeon","rooms","keys","doors","loot","maze"]
summary: "Prove a route from entrance to exit before decorating the rooms."
---
# Dungeon runs

Prove a route from entrance to exit before decorating the rooms.

Open [[Expedition]] for the integrated example. Play a seeded dungeon from the first cell to the exit with server-checked moves, locks, keys and an end state.

## Layout
Save a run seed. Build a graph with [[Maze]] and place locks through [[DungeonKeys]]. Simulate collecting each key and opening each door from the reachable side. Use [[RoomBag]] to match modular exits, orientation and budget. If a decorative room fails the fit test, fall back to an open passage with the same connectors.
## Encounters
Keep one entry landing clear. Choose a room event through [[EncounterDeck]] and constrain active pressure with [[ThreatDirector]]. Break long corridors with a sightline to the next objective. Reserve a safe return to the exit after the final encounter.
## Test
Replay the same seed, then inspect edge seeds with short paths. Validate rotated entrances, headroom, physical collision and rewards after a disconnect. Never place required loot behind its own lock.

See [[Route testing]], [[Scene review]] and [[Game plans]].
