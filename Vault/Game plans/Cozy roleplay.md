---
tags: ["guide","roleplay","hotel","building","home","housing","decorating"]
summary: "Give guests useful permissions without surrendering ownership of a plot."
---
# Cozy roleplay

Give guests useful permissions without surrendering ownership of a plot.

## Rooms
Grant one exclusive slot through [[PlotClaims]]. Keep a persistent furnishing layout separate from the temporary server slot. Save template keys and local transforms relative to the house origin. Validate scale, costs, bounds and item ownership on the server through [[BuildGrid]] and game-specific checks.
## Visits
Use [[HousingAccess]] for expiring keys. Visiting, decorating and opening storage need distinct privileges. Recheck authority on commit when someone is already dragging an item. Keep an exit route open even in a fully furnished room.
## Test
Revoke a guest while the placement preview is active. Reload the same layout onto another plot orientation. Verify the door still clears a chair, the camera can enter and storage cannot be accessed after the owner leaves.

See [[Moving parts]], [[Cabin roof fit]] and [[Game plans]].
