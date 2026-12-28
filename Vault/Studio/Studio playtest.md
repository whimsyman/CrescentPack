---
tags: ["guide","studio","playtest","mcp","output","multiplayer","testing"]
summary: "Record observable results for the feature under test and leave the working session in a predictable state."
---
# Studio playtest

Record observable results for the feature under test and leave the working session in a predictable state.

## Before play
Identify the place, current mode and owner. Wait for the expected source revision to sync. Pick one normal case, one rejected action and one cleanup case. Keep a baseline of unrelated Output messages. Use isolated test data and a reversible scene.
## In play
Try a clean join. Perform the feature from the actual UI. Verify the visible effect, server state, other client's view and the next action. Respawn while the feature is active. Inspect client and server Output separately. Capture the camera angle that proves the result or exposes the defect.
## After play
End the test you started. Inspect the edit-time hierarchy and intended source diff. Remove only fixtures created for this test. If Studio was unavailable, distinguish local checks from live evidence and list the specific missing observation.

See [[Testing game logic]], [[Multiplayer tests]], [[Release checks]] and [[Device input]].
