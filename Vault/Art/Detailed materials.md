---
tags: ["guide","pbr","texture","materialvariant","surfaceappearance","normal","roughness","tiling"]
summary: "Choose physical repeat scale and edge treatment before spending memory on a larger texture."
---
# Detailed materials

Choose physical repeat scale and edge treatment before spending memory on a larger texture.

## Establish scale
Place a sample beside an avatar. Divide the planned repeat width by the number of boards, bricks or stones across it. Compare that width with a doorway or a handhold. Match scale and grain direction across corners. Inspect a three by three tiled plane for obvious seams and repeating stains.
## Separate the maps
Keep directional light out of the color map. Inspect normals under a rotating light and flip a mismatched channel only after comparing a raised edge with a known reference. Give exposed metal a different response from painted or dusty areas. Tune roughness to break up highlights without filling every pixel with noise.
## Choose a delivery size
Keep the editable master offline. Compare smaller exports side by side at play distance. Use the smallest map that preserves legibility and reuse a surface across props where its scale fits. Confirm the permitted size and owner in the live import workflow before upload.
## Failure cases
A black metallic panel needs a reflection environment or less exposed metal. A plastic stone wall usually needs rougher highlights and larger, quieter planes. Border lines often indicate inconsistent sampling or color padding at the texture edge.

See [[Low-poly art direction]], [[Lighting a valley]] and [[Performance budgets]].
