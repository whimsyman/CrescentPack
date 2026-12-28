---
tags: ["guide","datastore","saving","profiles","leases","server"]
summary: "A player profile needs one writer, a schema version and a plan for failed commits."
---
# Persistent profiles

A player profile needs one writer, a schema version and a plan for failed commits.

## Ownership
Create [[ProfileStore]] with a store handle and a lease in seconds. Generate a unique token for each player session. Open by user ID with server Unix time. A locked result keeps the player in loading or retry state. A schema error needs investigation. Never save blank defaults over an unavailable profile.
## Updates
Queue changes per player. Each transform takes the current durable data and revision and returns replacement data, or rejects the write. Treat nested tables shared by a shallow clone as read-only. A retried transform must compute the same result without playing sounds, granting instances or making network calls. Reconcile the in-memory cache from the committed record.
## Leave and recovery
Renew before the lease deadline even when gameplay is quiet. Stop accepting changes on loss of ownership. On player removal or shutdown drain queued work once and close with the latest valid update. Track retry counts and remaining time. An unavailable close needs a bounded retry policy. An expired owner must step aside.

Test old and new servers claiming the same ID, a failed close and a schema upgrade. Use [[Save migrations]] and [[Purchase receipts]].
