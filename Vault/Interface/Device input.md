---
tags: ["guide","mobile","touch","controls","keyboard","controller","gamepad","focus"]
summary: "Describe each action once and bind keyboard, touch and controller to the same state change."
---
# Device input

Describe each action once and bind keyboard, touch and controller to the same state change.

## Action map
Pick a primary action, a cancel and a contextual interaction. Give each a visible label or icon with text. Disable gameplay shortcuts while typing. When an overlay opens, move gamepad focus to a useful control. On close, restore the previous focus if it still exists.
## Touch
Test with a thumb over the button. Keep important feedback out from under it. Separate a movement drag from a tap on a world object. Handle a finger moving away, the window losing focus and the character dying mid-hold as cancel paths.
## Checks
Join using a controller alone. Switch to a mouse while a dialog is open. Rotate a narrow display and increase the text length. Confirm one press produces one request. Test a disconnected gamepad and a menu that closes during a charge.

See [[Responsive HUD]], [[InputBuffer]] and [[ChargeCast]].
