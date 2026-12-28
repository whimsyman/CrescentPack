---
tags: ["guide","rig","animator","animation","r6","r15","poses","markers","foot","slide"]
summary: "Block the contact poses on the rig the game actually uses, then shape the transitions."
---
# Rig animation

Block the contact poses on the rig the game actually uses, then shape the transitions.

## Establish weight
Record the support foot, root height and intended facing. Shift the hips over the planted leg before lifting the other. Keep an empty wedge between the arm and torso at the most important silhouette. An action should read from the back as well as the side.
## Time
Place anticipation, contact, overshoot and recovery keys first. Give a fast strike a slower approach. Mark the contact on the sampled frame. If the action holds a tool, inspect the grip and tip at each of those poses. The root can stay still while a movement controller handles travel.
## Debug
Pin a visible reference below the planted foot. Scrub at quarter speed and compare the world position to the reference. Fix hip drift before compensating with extra ankle keys. Check the transition into locomotion and the first frame after a loop. Confirm the target rig, animation owner, playback priority and active tracks in Studio.

See [[Timed actions]], [[Moving parts]] and [[Combat telegraphs]].
