---
tags: ["guide","wildlife","camera","exploration","collection","album","photo","safari","discovery"]
summary: "Explore a readable route, frame a moving subject and improve a persistent field journal."
---
# Wildlife photography

Explore a readable route, frame a moving subject and improve a persistent field journal.

## First playable minute

Start at a sign showing two silhouettes. Reveal a still subject near the path and another moving across the far bank. Keep the subject readable at the lowest intended zoom. Use [[PatrolRoute]] for movement decisions and [[Trails from the terrain report]] for the path. Practice with one fixed viewpoint before allowing a moving camera.

## Resolve the photograph

Validate the player, equipped camera, operating distance, cooldown and allowed viewpoint on the server. Resolve the requested target ID from the live collection. A reported camera angle describes intent and cannot prove visibility. Compare it with the range of motion allowed by the control scheme. Raycast for cover. For a strict leaderboard, use fixed observation points and a narrow set of validated orientations.

Pass verified values into [[CameraHunt]]. The module takes positive forward depth. For a point computed with `cameraFrame:PointToObjectSpace`, pass `-localPoint.Z`. Derive the subject radius from your own model. Feed vertical field of view and the allowed aspect ratio for a consistent score. A fully visible subject at the preferred size near the center scores well. Show a useful hint on rejection, such as moving back so the wings fit.

## Improve an album

Record successful scores in [[FieldJournal]]. Reward a new discovery separately from improving an entry. Save the improved journal and any unlocked rewards in the same trusted profile change. Do not count a repeated sighting as a new species. If IDs change, migrate the saved records explicitly before loading.

## Check

Test a subject behind a wall, one touching the view edge, one behind the camera, a switch from wide to portrait and a repeated shot after reconnect. Check that a failed shot gives feedback without a reward and that a better score preserves the prior unlocks.
