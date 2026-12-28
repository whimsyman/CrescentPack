---
tags: ["guide","ui","hud","gui","accessibility","readability","mobile"]
summary: "Give the player one decision at a time and preserve it across display sizes."
---
# Responsive HUD

Give the player one decision at a time and preserve it across display sizes.

## Composition
Anchor persistent state at a predictable edge. Keep the center free for aim and movement. Put the next objective near the area it explains. Reserve text width for the largest plausible number. Let labels wrap before shrinking the entire control.
## States
Draw empty, loading, verified, rejected and reconnecting versions of the panel. A pending purchase needs one disabled button and a readable reason. On rejection restore the server price and focus. Never erase the player's selection because an unrelated currency amount changed.
## Accessibility
Pair color with shape, text or position. Keep critical meaning visible with sound muted. A reduced-motion setting should remove shake, scale bursts and large transitions while preserving timing feedback. Test high brightness and dark scenes behind the same panel.

See [[Device input]], [[Visual effects]] and [[Timed actions]].
