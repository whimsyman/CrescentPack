---
tags: ["guide","distance","emitter","ambience","playback","mix","footsteps"]
summary: "Decide who should hear each sound, where it begins and how far it should travel."
---
# Spatial audio

Decide who should hear each sound, where it begins and how far it should travel.

## Scene map
Place a footstep at the contact, machinery at the moving mechanism and an interface confirmation in the listener's mix. For a long waterfall use a few close sources or a nearest-point strategy. Avoid overlapping identical copies along the entire bank.
## Mix
Define near, decision and background distances. Walk toward the emitter with the camera facing away, then cross behind it. A player should be able to act on the cue before reaching the danger. Decrease competing loops briefly during critical cues. Reserve a separate, adjustable category for ambience.
## Footsteps
Sample the supporting floor at foot contact, identify its material on a trusted surface and choose a compatible take. Avoid playing the same local prediction again on server confirmation. Check slopes, a missing floor hit and a silent fallback if an audio asset is unavailable.

See [[Rig animation]], [[Timed actions]] and [[Sound design]].
