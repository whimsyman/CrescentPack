---
tags: ["guide","pvp","rounds","teams","arena","matchmaking"]
summary: "Give every match an explicit start, end and tie rule before adding maps."
---
# Arena rounds

Give every match an explicit start, end and tie rule before adding maps.

Open [[MatchBoard]] for the integrated example. Run map voting, a balanced roster, round-scoped score events and exactly one result at the server deadline.

## First round
Let eligible players revise a vote with [[MapVote]]. Freeze the roster at countdown and use [[TeamDraft]] to distribute ratings. Drive the timer from one [[RoundFlow]] instance. Late arrivals can spectate until the next lobby. Pick a safe entry with [[SpawnDirector]] and place one visible [[ZoneControl]] objective between the teams.
## Invariants
Give every packet the current round ID. End scoring when results begin. Resolve a simultaneous capture and timeout in one documented order. Record the winner once before cleaning the map. Reject events from the past round.
## Try to break it
Have one team leave during countdown. Trigger a timeout while a capture is contested. Rejoin after the results and verify old listeners cannot award a second victory.

See [[Multiplayer tests]] and [[Game plans]].
