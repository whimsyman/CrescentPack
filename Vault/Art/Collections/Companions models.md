---
tags: ["assets", "models", "collection"]
summary: "Small woodland familiars. Design for an over-the-shoulder view. Turn the whole head at the neck and leave appendages free for local animation. moving hinge slide Brush"
---
# Companions models

Small woodland familiars. Design for an over-the-shoulder view. Turn the whole head at the neck and leave appendages free for local animation. moving hinge slide Brush

Dimensions are width × height × depth. Collision is a starting choice for the importer. Verify at avatar scale.

| Model | Triangles | Dimensions in studs | Collision |
|---|---:|---|---|
| Ember Fox | 2,418 | 2.646 × 3.209 × 4.249 studs | none |
| Tide Pup | 2,976 | 2.3 × 2.602 × 3.267 studs | none |
| Moon Kitten | 2,568 | 2.894 × 2.882 × 2.38 studs | none |
| Clover Bun | 2,522 | 2.177 × 3.519 × 2.46 studs | none |
| Sprout Slime | 1,018 | 2.086 × 2.462 × 1.907 studs | none |
| Lantern Bee | 2,466 | 3.756 × 2.234 × 2.886 studs | none |
| Pebble Owl | 2,400 | 1.907 × 2.701 × 1.965 studs | none |
| Star Whale | 1,640 | 3.597 × 2.362 × 4.328 studs | none |
| Peach Chick | 1,444 | 1.774 × 2.621 × 2.276 studs | none |
| Lotus Frog | 2,908 | 2.477 × 1.961 × 2.268 studs | none |
| Cocoa Bear | 2,742 | 2.09 × 2.947 × 2.338 studs | none |
| Glacier Cub | 2,866 | 2.095 × 3.015 × 3.391 studs | none |

## Moving parts

Use the fitted parent frame and preserve each named mesh. Coordinates below are local X, Y, Z in studs before scaling. See [[Moving parts]].

| Model | Node | Pivot |
| --- | --- | --- |
| Ember Fox | EmberFox_Neck | -0.355 / 1.513 / -0.987 |
| Ember Fox | EmberFox_Brush | -0.355 / 1.164 / 0.555 |
| Tide Pup | TidePup_Neck | -0.06 / 1.407 / -0.597 |
| Tide Pup | TidePup_Tail | -0.06 / 1.067 / 0.826 |
| Moon Kitten | MoonKitten_Neck | -0.535 / 1.369 / -0.367 |
| Moon Kitten | MoonKitten_Tail | -0.535 / 0.512 / 0.701 |
| Clover Bun | CloverBun_Neck | 0.266 / 1.177 / -0.268 |
| Lantern Bee | LanternBee_WingR_Glass | 0.35 / 1.333 / -0.017 |
| Lantern Bee | LanternBee_WingR | 0.35 / 1.333 / -0.017 |
| Lantern Bee | LanternBee_WingL_Glass | -0.352 / 1.333 / -0.017 |
| Lantern Bee | LanternBee_WingL | -0.352 / 1.333 / -0.017 |
| Pebble Owl | PebbleOwl_WingR | 0.556 / 1.268 / 0.089 |
| Pebble Owl | PebbleOwl_WingL | -0.556 / 1.268 / 0.089 |
| Pebble Owl | PebbleOwl_Neck | -0 / 1.35 / 0.249 |
| Star Whale | StarWhale_WingR | 0.843 / 0.667 / -1.065 |
| Star Whale | StarWhale_WingL | -0.843 / 0.667 / -1.065 |
| Peach Chick | PeachChick_WingR | 0.563 / 1.085 / -0.159 |
| Peach Chick | PeachChick_WingL | -0.563 / 1.085 / -0.159 |
| Peach Chick | PeachChick_Neck | 0 / 1.153 / -0.169 |
| Lotus Frog | LotusFrog_Neck | -0.013 / 0.915 / 0.29 |
| Cocoa Bear | CocoaBear_Neck | -0.059 / 1.283 / -0.051 |
| Glacier Cub | GlacierCub_Neck | -0.037 / 1.318 / -0.743 |
| Glacier Cub | GlacierCub_Tail | -0.037 / 0.957 / 0.73 |

## Tested travel

Use [[Mechanism]] with the fitted clone. Travel starts at zero, before model scaling. A negative value turns against the listed axis.

| Model | Piece | Motion | Axis | Limits |
| --- | --- | --- | --- | --- |
| Ember Fox | Brush | swing | 0 / -1 / -0 | -13 to 13 degrees |
| Moon Kitten | Tail | swing | -0 / 1 / 0 | -15 to 16 degrees |
| Lantern Bee | WingR | swing | -0 / 0 / 1 | -23 to 22 degrees |
| Lantern Bee | WingL | swing | 0 / -0 / -1 | -23 to 22 degrees |

## Import

Open Assets, select the model, add it to the project and review the GLB with Studio tools. Use a template for repeated scenery. Check nearby doors and ramps in a playtest.

[[Model collections]] · [[Low-poly art direction]] · [[Studio import]] · [[Performance budgets]]
