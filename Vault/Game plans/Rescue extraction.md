---
tags: ["guide","cooperative","evacuation","pressure","plates","puzzle","stagger","timing","extraction","rescue"]
summary: "Solve a two-person seal, survive a short interruptible hold and bank rescued cargo once."
---
# Rescue extraction

Solve a two-person seal, survive a short interruptible hold and bank rescued cargo once.

## Build the encounter

Start at a visible exit beacon. Put the controls on opposite sides of the same space. Both characters need a view of the shared progress indicator. Teach the hold with no enemies. The second room can introduce an interrupting guard. Make the hazard visible in time to leave a plate deliberately.

## Resolve occupancy

Measure all plate contacts together on the server. Deduplicate touches from the same character's limbs. Use [[PlateCrew]] with a maximum sample gap suited to your update interval. The same player standing across two plates cannot satisfy the pair. A complete hold produces one trigger. Move the gate with [[Mechanism]] after checking its swing volume.

## Rescue

Open one [[Extraction]] gate per round with room for the expected roster. Give each attempt a server-issued ticket. Check proximity, survival and contest state on each tick. Contest resets the timer. Death and leaving abort the attempt. Use a fresh ticket on the next try. Give departing users an explicit cleanup path. Completed users keep their record until the match ends.

If combat is present, [[PoiseMeter]] can create a temporary escape window. Use validated hits only. Display stun and immunity as separate phases so the next attack makes sense.

## Bank and test

Resolve cargo from the server inventory. Apply the unique round-and-user claim and its reward atomically in the profile. The round object alone cannot make a reward durable across crashes. Test repeated completions, disconnection during the claim, a new round with the same user and failure just before the timer reaches zero.

See [[Revive]], [[Survival expedition]], [[Rewards]] and [[Persistent profiles]].
