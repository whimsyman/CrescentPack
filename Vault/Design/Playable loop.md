---
tags: ["guide","design","production","prototype","scope"]
summary: "Choose one repeatable decision and make its payoff visible before building the rest of the game."
---
# Playable loop

Choose one repeatable decision and make its payoff visible before building the rest of the game.

## First minute
Write the designer's promise as a verb, a target and a change. For a port game, carry fragile cargo across a tilting deck to earn a safer handcart. Build the dock, one crate and one destination. Give the player a loss they can explain. Dropping the crate costs time but leaves the route open.
## State and feedback
| Event | Server | Player sees |
|---|---|---|
| Claim | Check reach, owner and free hands | Cargo above hands |
| Handoff | Match parcel and destination once | Seal breaks, wallet updates |
| Fall | Release the claim before respawn | Beacon over the dropped parcel |

Test with two clients reaching for the same box. Only one can own it. Let a new player try again without instructions. Watch where they turn, wait or miss a cue. Add upgrades after the second trip is fun.

Read [[Game plans]], [[ParcelRoute]] and [[Remote validation]].
