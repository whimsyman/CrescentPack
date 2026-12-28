---
tags: ["guide","meshpart","collision","physics","hull","stairs","geometry"]
summary: "Match physical contact to the player's route and the object’s job."
---
# Collision design

Match physical contact to the player's route and the object’s job.

## Choose a proxy
For static scenery use simple boxes on broad walls and a clean ramp under stair treads. Keep a separate collider at each side of an archway. A single convex hull can block open space. Disable contact on leaves, fine rails, tassels and decorative bolts unless needed by a mechanic. Deliberately decide which objects participate in queries and touch.
## Fit
Compare visible surfaces against the proxy from the front and side. Keep the ramp's ends flush with both floors. For a rotating door, align the moving collider with its hinge and test an occupied doorway. A decorative client animation cannot guarantee passage on the server.
## Verify
Walk, jump, backpedal and push against corners. Fire any project-specific detection ray through the opening. Compare results from each side. Test camera movement and navigation after any mesh scale change.

See [[Moving parts]], [[Route testing]] and [[Studio import]].
