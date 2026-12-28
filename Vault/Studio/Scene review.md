---
tags: ["guide","studio","geometry","floating","clipping","flicker","z-fighting","intersection"]
summary: "Review support, edge gaps and repeated surfaces from the camera that will see them."
---
# Scene review

Review support, edge gaps and repeated surfaces from the camera that will see them.

## Pass one
Limit the scan to the changed folder and nearby obstacles. Look below the lowest visible corners before declaring an object floating. A large bounding box can include an empty arch. A beam may hang from a cable. Mark ambiguous results for visual inspection rather than moving every flagged part.
## Pass two
Orbit at shallow angles to find alternating surfaces and seams. Remove duplicate faces or give trim a real return and depth. Test a gate through its full swing. Check both approach directions beneath bridges, awnings and stairs. Use [[Cabin roof fit]] for roof intersections.
## Pass three
Record a fixed view before and after. Compare silhouette, contact shadow, camera clearance and path width. Repeat the run with the intended collision. Review unloaded neighbors again after streaming completes. Keep a note of any part the scan could not cover.

See [[Studio playtest]], [[Moving parts]] and [[Collision design]].
