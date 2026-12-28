---
tags: ["guide","layout","composition","home","furniture","pivot","interior","placement"]
summary: "Arrange props as a fitted room and test the clearance of moving parts."
---
# Fitted rooms

Plan the space a player will occupy before dressing it. At the intended scale, test the widest avatar you support. Measure the approach to each chair, the entry aisle and the path around an open door. Stand at the actual camera height to check sightlines.

## Sunlit loft

Use `open_layout` with `name = "loft"` for the measured plan and its reference picture. The shell has a cutaway front and right edge, with its walking surface half a stud above the origin. Keep the near edge clear for entry. The base occupies about 29.1 by 19.1 studs. Fifteen loft models provide a sleeping area, a study and a reading corner. Three optional companions rest on the bed, sofa and floor. Pass `omitOptional = true` for furniture alone.

Match the live set names with `studio_templates` and supply a `sets` mapping if needed. Compare sizes in studs. The layout requires the same fitted models. Pass the layout object alongside the confirmed Studio ID, string place ID and unused Workspace path to `studio_place`. It stages the group before attaching it. It cannot import a missing model. Test in Edit mode before a playtest and keep the original templates in ServerStorage.

## Daybreak café

Use `name = "cafe"` for a seventeen-piece layout with the sugarstreet set. The counter top is at 3.5 studs. Both tables have a thin ceramic surface at 3.327. Check clearance at the service entrance, between the tables and under the front valance. Keep the side aisle open. The espresso machine has a Press lever, and the treat box has a sliding Lid. Model scale affects the lid travel. Place copies of the food as decorations or bind serving interactions in the game. The props are visual and do not award purchases on their own.

## Calder Works

Use `name = "factory"` and the assembly set for an eleven-piece line with a hopper, transfer belt, press, scanner and collector. Two parcels sit on it for scale. Move a parcel clear before lowering the press. The Gate and GateBack panels, Reader, Piston, Return flap and two buttons have independent fitted ranges. Pair the visual motion with the Conveyor, ProductionLine and Mechanism systems. A server-owned record drives the payout. A local touch or a mesh appearing at the end of the line cannot prove delivery.

The level modules snap every six studs, measured from center to center. The conveyor surface is 1.12 studs above the base. A lift rises three studs over its six-stud run. Support the next belt at the upper elevation.

## Build another room

Anchor furniture to the floor and small objects to their supports. Store horizontal offsets and bottom height separately. For uniform scale s, transform an offset with `anchor:PointToWorldSpace(offset * s)`. Compose local yaw on the right. For manual placement use explicit bottom heights and `fresh = true`. Avoid grounding a stack by raycasting through the ceiling. Confirm each model's local pivot and underside. Test drawers fully open, clock hands at 12 and a chair through its full revolution. Check the underside of desks when a body clips during sitting.

See [[Moving parts]] for independent hinges and sliding pieces.
