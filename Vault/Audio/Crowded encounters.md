---
tags: ["guide","vfx","sound","audio","budget","ducking","mix","voices","priority","playback","cleanup"]
summary: "Preserve the timing of the important action when many players trigger the same effect."
---
# Crowded encounters

Preserve the timing of the important action when many players trigger the same effect.

## Make the budget measurable

Assign costs from a measured scene. Separate a projectile warning from distant dust. A four-unit warning in an eight-unit budget can displace two lower-priority two-unit loops. It cannot displace equal-priority warnings. Measure the combined cost on the target device and leave room for critical UI feedback.

Use [[CueBudget]] for one listener or one effect pool. Process every returned retirement handle even if the new admission fails. Stop and clean each retired instance. On natural completion, release that specific handle. Avoid deleting an active instance by its asset name because several identical casts can overlap.

## Recover timing

Create a [[CueClock]] per action. Advance with elapsed time from the accepted start. A client catching up after a pause can skip an expired flash and resume a longer loop at the correct age. Track cleanup independently of the clock, which only tells you about marker crossings.

## Make space

Use [[MixEnvelope]] for alert and dialogue gain changes. Set a separate key for each reason. Read from the unducked bus level every frame to avoid compounding the gain. On interruption release that key and keep any other active reason.

## Repeat the test

Trigger ten attacks, cancel half and leave the scene. Check that each pool returns to zero, that an old callback cannot clear a replacement sound, and that gameplay still resolves with effects disabled. Systems installed under the server tree cannot be required by a client. Put cosmetic-only copies of the pure helpers and their Guard dependency into your project's shared code folder if playback is client-side. Retain authoritative state on the server.

See [[Timed actions]], [[Performance budgets]] and [[Sound design]].
