---
tags: ["guide","stealth","npc","guards","vision","hearing","chase","patrol","ai"]
summary: "Make detection legible by separating a noise, an investigation and a confirmed sighting."
---
# Stealth encounters

Make detection legible by separating a noise, an investigation and a confirmed sighting.

## Senses
Start one guard on a [[PatrolRoute]]. Filter nearby candidates through [[InterestGrid]]. Use range and facing before a more expensive visibility query. Feed validated sight and noise into [[Suspicion]]. An investigation should lead to the last credible location. Avoid tracking the exact position of a hidden player.
## Behavior
Show the direction of attention through head turn and pacing. Preserve time for a player to break line of sight. Use separate cues for investigation and pursuit. Distribute path refreshes through [[WorkBudget]] so guards do not all update at the same instant.
## Tests
Cross two floors with the same horizontal coordinates, hide behind thin cover and make a sound near a closed door. Remove the target and verify the guard can return to patrol.

See [[Spatial audio]], [[Performance budgets]] and [[Game plans]].
