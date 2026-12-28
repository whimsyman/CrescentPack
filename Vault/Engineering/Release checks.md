---
tags: ["guide","release","deployment","regression","rollback"]
summary: "Prove one complete session works in a test environment before releasing a change."
---
# Release checks

Prove one complete session works in a test environment before releasing a change.

## Record
Keep a source revision, compatible data version, asset owner, place target and feature switches together. Verify the production mapping excludes fixtures. Run the Luau scanner, module specs and the relevant Studio tests. Review every warning that affects persistence, permissions or a player-facing purchase.
## Rehearse
Join a new session, earn something, rejoin and spend it. Replay a rejected request. Let a second player join halfway through. Verify audio and uploaded images under the actual target permissions. Measure the busiest moment on a modest device.
## Rollback
Define a visible failure signal such as repeated lease failures or a rising rejection rate. Assign a person to watch it. Disable the changed feature before reverting incompatible data readers. Retain an auditable recovery plan. Test the pinned older build against the newest saved fixture.

See [[Save migrations]], [[FeatureRollout]], [[Studio playtest]] and [[Economy audit]].
