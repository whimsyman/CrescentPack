---
tags: ["guide","card","deck","turns","draft","strategy","private","hand"]
summary: "Separate public board state, private hands and draw order."
---
# Card battles

Separate public board state, private hands and draw order.

## Setup
Construct the server's card definitions and shuffle [[Deck]] with an injected random source. Give each player a [[Hand]]. Send only their cards and the opponent's visible counts. Manage action priority through [[TurnOrder]]. For draft play use [[DraftPacks]] and a defined timeout choice.
## Resolve
Ask for a card instance, target and expected revision. Validate owner, turn, cost and target before removing the card. Apply the action to a staged state. Commit hand, cost, board outcome and next revision together. Reveal only the information the rule permits.
## Tests
Play the same card twice, exhaust the draw pile, attempt an opponent's turn and rejoin during a draft. Check conservation across deck, hands, board and discards after every move.

See [[Multiplayer tests]] and [[Game plans]].
