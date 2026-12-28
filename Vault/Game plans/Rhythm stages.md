---
tags: ["guide","rhythm","timing","calibration","beat","input"]
summary: "Judge a bounded sequence of authored actions against one shared clock."
---
# Rhythm stages

Judge a bounded sequence of authored actions against one shared clock.

## Prototype
Use a short sequence of visual pulses and original percussive cues. Schedule them from the round start. Compute each lane's position from elapsed time to its target. An accumulated frame counter will drift on slower devices. Use [[RhythmJudge]] for nearest unclaimed actions and advance misses even if there is no input.
## Calibration
Measure output and input delay separately. Keep local visual feedback responsive. Validate score with bounded timing allowances and rate limits on the server. Permit modest accessibility windows and document scoring differences.
## Edge cases
Try an input exactly between two pulses. Press the same button twice. Change focus mid-round. Simulate a slow frame spanning several expected actions. End with the expected number of judged and missed events.

See [[Timed actions]], [[Device input]] and [[Game plans]].
