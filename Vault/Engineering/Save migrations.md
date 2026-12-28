---
tags: ["guide","migrations","datastore","rollback","schema"]
summary: "Upgrade old save shapes one version at a time with fixtures from every release."
---
# Save migrations

Upgrade old save shapes one version at a time with fixtures from every release.

## Write the contract first
Keep the storage envelope version separate from your game's data version. A new bag format can live inside the existing envelope. Refuse versions from a newer deployment. Before any live rollout, inventory the old fields, defaults and maximum possible counts using anonymized fixtures.
## Example change
Move a legacy `gold` integer into `money.coins`. Validate both fields. If both are present and disagree, return a conflict for investigation. Clone the nested money table, set the canonical value once, then advance the data version. Never add the two balances.
## Acceptance tests
Migrating a fixture twice produces the same data. The old table stays unchanged. A corrupt bag fails closed. Verify old servers cannot write the new format away. Rehearse recovery on a separate store, including a rollback after a newer player has already saved.

See [[Persistent profiles]], [[FeatureRollout]] and [[Release checks]].
