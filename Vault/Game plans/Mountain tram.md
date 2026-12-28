---
tags: ["guide","transport","tram","lift","zipline","gondola","boarding","synchronized","terrain"]
summary: "Give players a moving landmark with a predictable boarding window and a visible return journey."
---
# Mountain tram

Give players a moving landmark with a predictable boarding window and a visible return journey.

## Give the line a purpose

Frame a distant ridge from the start station. The lower route should be playable without waiting for the cabin. Put the return platform in view before the first drop. Use one cable with two stations for the first pass. Choose cable points that rise above each obstacle plus the complete hanging cabin.

## Drive the cabin

Use [[Ropeway]] with a trusted start epoch, travel duration and endpoint pause. The first trip starts immediately at A. Subsequent stops expose the station and departure time. Read the current pose from that time, including for a late join. Do not advance a local index per frame.

`tangent` follows the authored path. For a cabin facing the direction of motion, reverse it when the trip is inbound. Use a fixed station orientation when speed is zero. Blend corners with a short look-ahead from [[TrailGuide]]. Use position interpolation separately from the actual passenger transport. A moving visual alone does not secure a rider.

## Board safely

Check the active station, leg, remaining time, rider eligibility, free seats and real distance before binding the rider. Use a seat reservation per player. Stop accepting new passengers while closing doors. Release a reservation when a character resets and restore control at a clear exit.

## Check

Test two riders claiming the last seat, a request sent just before departure, a stale leg after one round trip, a client joining halfway and a player resetting while the cabin is turning. Inspect the full route at avatar scale with [[Collision design]] and [[Route testing]].
