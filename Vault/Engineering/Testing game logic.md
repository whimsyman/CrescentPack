---
tags: ["guide","tests","specs","simulator","luau","debugging"]
summary: "Use the local Luau runner for deterministic rules, then test engine behavior in Studio."
---
# Testing game logic

Use the local Luau runner for deterministic rules, then test engine behavior in Studio.

## Pick a boundary
Put invariants in a plain module. Inject time, storage, randomness and the caller's identity. A test receives the module as `M` and supplies a fresh fixture. Open [[Wallet]] for a small example or [[ProfileStore]] for a storage double.
## Test matrix
| Case | Assert |
|---|---|
| Exact limit | Succeeds once |
| One beyond | Rejects, input untouched |
| Same packet twice | No repeated award |
| Next actor at same time | Independent outcome |
| External failure | Can retry without corrupting state |

Use Systems to run the packaged specs and the installed copies. Read the first failing assertion in the relevant module before changing callers. Keep a failing fixture when fixing a bug. A passing pure test says little about latency, physics, avatar scaling, permissions or asset moderation. Finish with [[Studio playtest]].
