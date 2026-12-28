---
tags: ["guide","purchases","marketplace","monetization","receipts","grant"]
summary: "Use one server receipt handler and commit the purchase identifier with the actual reward."
---
# Purchase receipts

Use one server receipt handler and commit the purchase identifier with the actual reward.

## Grant path
Resolve the recipient from the receipt. Wait for an owned profile and known product mapping. Run [[Receipts]] in the durable profile update. It validates identity, applies [[Rewards]] and stores the purchase ID alongside the product ID. A repeated matching purchase can acknowledge the existing grant.
## Failure path
An absent player, full bag, unknown product, failed write or lost lease leaves the grant pending. Keep the old data. Surface a clear retry message and record the failure type. A prompt closing tells the UI to stop spinning. Only the durable grant determines purchase success.
## Tests
Replay a purchase after the save succeeded but the acknowledgement was lost. Repeat on a second server. Check two legitimate purchases of the same product with different IDs. Plan for receipt history growth before profile records approach their size budget. Review current Roblox marketplace policy, eligibility and the experience owner configuration before publishing.

See [[Policy]], [[Persistent profiles]] and [[Economy audit]].
