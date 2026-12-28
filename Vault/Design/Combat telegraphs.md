---
tags: ["guide","combat","warning","hitbox","readability","dodge","timing"]
summary: "Let the player read the direction and active area before an attack can connect."
---
# Combat telegraphs

Let the player read the direction and active area before an attack can connect.

## Timeline
Write down start, commitment, active interval, recovery and cancellation. Give the anticipation a different silhouette from the hit. Choose one sound onset for commitment and save the strongest transient for impact. Position the warning in world space when it describes a world-space danger.
## Authority
The server owns phase and target eligibility. Use [[HitWindow]] for repeated contact decisions and [[DamageLedger]] for attribution. The client can anticipate motion, then reconcile against the accepted event ID. An animation marker alone cannot authorize damage.
## Test
Stand just inside and just outside the edge, behind cover and on a higher ledge. Turn off particles, mute audio and lower rendering quality independently. The decision must remain readable. Cancel the attacker before commitment and again after commitment to verify both branches.

See [[Timed actions]], [[Action RPG]] and [[Remote validation]].
