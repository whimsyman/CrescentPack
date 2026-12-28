---
tags: ["guide","debugging","errors","regression","symptoms","troubleshooting"]
summary: "Search the exact visible failure, then collect evidence for one likely cause at a time."
---
# Debugging by symptom

Search the exact visible failure, then collect evidence for one likely cause at a time.

## Capture
Write down the smallest reproducible action, expected result, actual result, version, actor and location. For a visual bug record the camera and model transform. For a failed transaction record the order number, accepted revision and reason code. Exclude credentials and private player data.
## Isolate
Compare two runs that differ by a single variable. Solo versus multiplayer separates some timing failures. A clean rig separates animation content from an existing controller. A stationary camera separates geometry issues from motion. Search Crescent using the visible symptom plus the relevant class or system.
## Repair
Create one failing fixture or a repeatable camera shot. Fix the first state where the two runs diverge. Repeat the original case, a nearby valid case and a cancellation or rejection case. Add a regression test and remove temporary tracing.

See [[Scene review]], [[Studio playtest]], [[Testing game logic]] and [[Performance budgets]].
