---
tags: [studio, grip, animation, equipment, bow, pickaxe]
summary: "Match the Daywork prop to the clip, verify where it lands, and remove it on unequip."
---
# Fitting a held prop

A clip can rotate a hand convincingly and still miss the chopping block. Check three points separately. The handle must sit in the palm. A two-handed pose must keep the support hand near the shaft. The working edge must meet the target when the marker fires.

## Set up a test

1. Use [[Studio import]] for the Daywork collection. Keep the model scale at one and the grip pivot at its original position. Use a copy of your place and a default-sized test rig first.
2. Generate the clip in Crescent. Open its measurements and look for `equipment.prop`. The app includes a fit only if the item, length and contact all match. A custom tool can use `handToHandle` directly.
3. Place the generated Grip module in a server-owned folder. Install [[HeldProp]] for a rigid, cosmetic model. If your Tool already has a handle joint, adjust that joint instead of creating another.
4. Mount once on equip. Keep the returned handle. Use `:detach()` during unequip or a rig change, including interrupted actions. The system rejects scaled templates, active Tools, extra joints and scripts.

```luau
-- Example in a server test with the helper and exported grip beside this script
local HeldProp = require(script.Parent.HeldProp)
local grip = require(script.Parent.mine_oreGrip)
local models = game:GetService("ServerStorage"):WaitForChild("CrescentModels")
local set = models:WaitForChild("daywork") -- replace with your imported set name
local function equip(character)
    local handle, reason = HeldProp.mount(character, set[grip.propName], grip)
    assert(handle, reason)
    return handle
end
```

## Matching props

| Action | Template | Detail to inspect |
|---|---|---|
| mine_ore | BasaltPick | The point on the left, 0.713 stud from the shaft |
| forge_strike | MasonsHammer | The forward corner of the hammer face |
| woodcut | WoodcutAxe | The cutting edge at `[0,-0.565,-2.443]` in grip space |
| sword_strike, crosscut, tide_cut, r6_swipe | KestrelSword | The tip four studs from the hand |
| rod_cast, reel_pull | RiverRod | The end of the bent blank and the transition between clips |
| potion_drink | CloverTonic | The rim as the rig tilts its head |
| bow_draw | PeregrineBow | The nock follows the free hand until Release |

On the PeregrineBow, call `handle:setDrawn(true)` at the start of the pull and `handle:setDrawn(false)` at Release. Two beams connect the limb tips to the left hand. Restore the resting string when the track stops early as well. Spawn a separate arrow if the game needs one.

## Verify before adding rewards

Slow the clip, pause at the marker and compare the world position from `handle:contactPosition()` to the visible hit. Check the head from behind the avatar. Repeat with your supported proportions. Keep grants, damage, range and line of sight in server code. An animation marker can time a sound or local dust, but it cannot prove that a hit was valid. See [[Remote validation]], [[Timed actions]] and [[Rig animation]].

Creator Hub references include [model scale and pivots](https://create.roblox.com/docs/reference/engine/classes/Model), [weld frames](https://create.roblox.com/docs/reference/engine/classes/Weld) and [beam attachments](https://create.roblox.com/docs/reference/engine/classes/Beam).
