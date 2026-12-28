---
tags: ["server", "systems", "directory"]
summary: "Choose one authoritative rule at a time. Each module includes a plain Luau test and a list of dependencies."
---
# Server modules

Choose one authoritative rule at a time. Each module includes a plain Luau test and a list of dependencies.

Start with [[Installing systems]] and [[Remote validation]]. Run the included specs in a fresh project before connecting remotes or real data stores.

## Building

- [[Blueprint]] — Audit an entire saved layout against plot bounds, unique object IDs, occupied cells and material costs.
- [[BuildGrid]] — Reserve rotated rectangular footprints and reject out-of-bounds or conflicting cells.
- [[StructureSupport]] — Find unsupported building pieces after removing a post, wall or foundation.

## Cards

- [[Deck]] — Shuffle a server-owned deck, draw without replacement and recycle discards.
- [[DraftPacks]] — Pass a synchronized table of card packs after every seat makes one selection.
- [[Hand]] — Manage private hands with draw limits, card costs and single-use turn revisions.

## Co-op

- [[Extraction]] — Validate a timed evacuation, reset on interruption and reject stale completion attempts.
- [[PlateCrew]] — Hold several distinct pressure plates with a different character on each for an uninterrupted interval.

## Combat

- [[AssistCredit]] — Attribute assists and proportional integer shares from recent confirmed damage.
- [[BallisticArc]] — Subdivide a projectile path under constant acceleration into short raycast segments.
- [[BossPhases]] — Emit each crossed boss-health threshold, even when one hit skips a phase.
- [[ChargeCast]] — Track hold-to-charge actions with minimum windup, full power and timeout.
- [[ComboChain]] — Validate attack sequences and apply buffered follow-up windows and recovery.
- [[Cooldowns]] — Limit ability charges with sequential recovery and an accurate time-to-next-charge.
- [[Damage]] — Resolve armor, temporary shields, invulnerability and knockout transitions.
- [[DamageLedger]] — Divide a fixed bounty among recent contributors with deterministic integer rounding.
- [[EncounterDeck]] — Spend a threat budget on weighted enemy groups while respecting per-type caps.
- [[HitWindow]] — Deduplicate hit targets inside a server-timed melee or area attack.
- [[InputBuffer]] — Consume a timed sequence of validated actions once for a combo or animation cancel.
- [[Magazine]] — Manage a server-owned clip, spare rounds, shot sequence and interruptible reload.
- [[Parry]] — Resolve a single directional parry with startup, an active window and recovery.
- [[PoiseMeter]] — Accumulate stagger, decay it after a quiet interval and allow one break per recovery window.
- [[Revive]] — Track a downed player, an exclusive teammate rescue and the bleed-out deadline.
- [[ShieldRegen]] — Absorb incoming damage and restore a shield only after an uninterrupted delay.
- [[Stamina]] — Spend energy immediately, delay recovery and clamp regeneration to a maximum.
- [[StatusEffects]] — Stack and refresh timed effects with capped stacks, expiry and periodic ticks.
- [[StrikeCast]] — Resolve one timed melee swing with reach, facing, friendly-fire, obstacle and repeated-contact checks.

## Commerce

- [[EggHatch]] — Calculate changing pity odds and transact a single egg with a policy gate.
- [[Policy]] — Guard paid randomized items and paid-item trades with per-player policy results.

## Competition

- [[CaptureFlag]] — Coordinate pickup, carrier drops, automatic returns and home-base capture rules.
- [[Elo]] — Calculate zero-sum rating changes for wins, losses and draws with configurable K.
- [[Ranking]] — Sort high scores or best times with stable tie breaks and shared competition ranks.
- [[ZoneControl]] — Contest a point, neutralize the previous owner and earn a new capture.

## Economy

- [[Barter]] — Validate a two-way item exchange and prepare both updated bags together.
- [[Crafting]] — Consume ingredients, charge a fee and create a recipe output in one step.
- [[Inventory]] — Stackable inventory transactions with a server catalog, per-item limits and slot counts.
- [[Rewards]] — Commit currency and item bundles together without partial payouts.
- [[Shop]] — Purchase server-priced items in batches with balance and capacity checks.
- [[StoreOrders]] — Fulfil a fixed-price item order with bounded quantities and an immutable sale receipt.
- [[VendorStock]] — Sell limited inventory with restock intervals, purchase caps and quotes tied to the current rotation.
- [[Wallet]] — Capped integer balances and all-or-nothing debit and credit operations.
- [[WeightedLoot]] — Build a probability table and sample it once with a server roll.

## Exploration

- [[CameraHunt]] — Frame a visible target and score a wildlife photograph using field of view, distance, size and composition.
- [[FieldJournal]] — Keep the best score per discovery and latch album milestones once, even after loading a prior session.

## Feedback

- [[CueBudget]] — Fit overlapping sounds and visual cues into a weighted budget with priority and safe preemption.
- [[CueClock]] — Dispatch named cue markers once in order, including equal timestamps, missed frames and late joins.
- [[MixEnvelope]] — Smooth the volume of a sound bus around overlapping alerts using a time-based attack and release.
- [[SurfaceSteps]] — Choose alternating foot contacts from grounded travel and rotate takes for eleven surface sounds.

## Foundation

- [[ActionRouter]] — Route a bounded player action through payload checks, a token bucket and a monotonic sequence.
- [[Cleanup]] — Release connections, objects and callbacks in reverse order with idempotent teardown.
- [[FeatureRollout]] — Assign stable rollout cohorts and preserve explicit include and exclude overrides.
- [[Guard]] — Validate network numbers, identifiers and bounded strings before using them.
- [[RateLimit]] — Token buckets for per-player remote calls with burst capacity and gradual refill.
- [[SnapshotStream]] — Send small ordered state patches and request a full snapshot after a missed revision.
- [[WorkBudget]] — Schedule bounded batches of background work with deduplication and cancellation.

## Multiplayer

- [[MapVote]] — Accept one revisable vote per eligible user and resolve ties in a preset order.
- [[MatchBoard]] — Run map voting, a balanced roster, round-scoped score events and exactly one result at the server deadline.
- [[MatchQueue]] — Queue intact parties, reject duplicate membership and fill matches without splitting friends.
- [[RoundFlow]] — Coordinate lobby, countdown, active play and results with server deadlines.
- [[TeamDraft]] — Snake draft teams using ratings, then balance sizes and rating totals.

## NPC

- [[PatrolRoute]] — Advance an NPC through a looping or reversing route with waypoint dwell times and stale-path rejection.
- [[Suspicion]] — Accumulate vision and noise, investigate briefly and lose a hidden target over time.
- [[ThreatDirector]] — Budget incoming enemies by cost, simultaneous slots and spawn cadence.

## NPCs

- [[Threat]] — Decay enemy aggro, remove unreachable targets and apply target-switch hysteresis.

## Obby

- [[AirJump]] — Track a coyote-time jump, buffered input and a limited number of midair jumps.
- [[Checkpoints]] — Ordered stage progression with monotonic unlocks and replayable respawn selection.
- [[CollapseTiles]] — Arm, drop and restore breakaway platforms using absolute deadlines.
- [[MovingPlatform]] — Interpolate a shared shuttle with endpoint pauses from one server timeline.

## Persistence

- [[ProfileStore]] — Acquire, refresh and release a leased player profile with conditional DataStore writes.
- [[Receipts]] — Deduplicate developer product grants by purchase ID alongside the saved reward.

## Progression

- [[DailyMissions]] — Rotate a daily objective list at a configurable reset hour and settle all matching quest steps atomically.
- [[DailyRewards]] — Advance a UTC day streak, wrap the reward cycle and recover after a missed day.
- [[Experience]] — Carry XP through multiple level-ups using a cost curve and a level cap.
- [[Mailbox]] — Queue expiring server rewards and claim currency and items together with a durable claim marker.
- [[Prestige]] — Reset selected resources for a permanent multiplier after a rising threshold.
- [[PromoCodes]] — Redeem bounded case-insensitive promo codes with activation, expiry and replay checks.
- [[Quests]] — Track ordered objectives, cap progress and settle the last reward once.
- [[Reputation]] — Apply bounded faction standing and collect newly crossed rank thresholds.
- [[SeasonPass]] — Grant earned free or premium pass tiers with independent claim records.

## Puzzle

- [[Circuit]] — Rotate pipes and flood connected reciprocal sockets to verify powered targets and leaks.
- [[LightsPuzzle]] — Toggle a cell and its neighbors on a rectangular lights-out board with a guaranteed solution.
- [[PairMemory]] — Resolve a two-card memory game with delayed reveal, turn rotation and private face values.
- [[PuzzleSequence]] — Detect overlapping symbol sequences and report progress after each input.
- [[TileSlide]] — Create solvable sliding tiles, track legal moves and recognize a restored picture.

## RPG

- [[Dialogue]] — Resolve conversation branches with server-side requirements and validated transitions.
- [[Durability]] — Apply tool wear and quote a material repair without consuming partial ingredients.
- [[Equipment]] — Equip owned gear into compatible slots and total its stat modifiers.
- [[SetBonuses]] — Count distinct equipped items and activate every reached set threshold.
- [[TalentTree]] — Spend points on a prerequisite graph with ranked talents and exclusive branches.

## Racing

- [[DriftScore]] — Chain controlled slides, bank after recovery and cancel points on a crash.
- [[GhostRun]] — Record a bounded server replay with position interpolation, short-arc steering and discontinuity checks.
- [[KartSession]] — Interpolate exact gate times between car samples and enforce ordered laps, step bounds and split durations.
- [[PitCrew]] — Schedule repairs, refuelling and tyre changes while a vehicle remains stationary in a pit box.
- [[RaceGate]] — Detect forward crossings of a finite gate even when a kart moves past it between updates.
- [[RaceTimer]] — Track ordered gates, lap splits, final times and minimum section duration.
- [[Relay]] — Enforce baton order, checkpoint splits and handoffs between verified teammates.
- [[Slipstream]] — Build a capped drafting bonus behind a moving vehicle, with lateral, height, speed and sight checks.
- [[TimeTrial]] — Keep personal best runs with bounded ghost samples and interpolate playback.

## Rhythm

- [[RhythmJudge]] — Assign input to the nearest unclaimed timing window and count expired notes.

## Roleplay

- [[CheckIn]] — Book time slots without overlapping reservations, with cancellation and cleanup.
- [[HousingAccess]] — Manage revocable home keys with time limits and separate visit, decorate and storage privileges.
- [[ParcelRoute]] — Validate multi-stop deliveries using cargo capacity, delivery windows and server-measured distance.
- [[WorkOrders]] — Run timed job orders with server-assigned stations, sequential steps and quality bonuses.

## Simulation

- [[Farming]] — Advance crop stages and apply a bounded watering boost before harvest.
- [[FarmMarket]] — Plant, water, harvest and sell through one profile without losing a crop when storage is full.
- [[Fishing]] — Manage one cast per player, a randomized bite window and a weighted catch.
- [[Incubator]] — Reserve incubation slots, cap time skips and collect a finished companion once.
- [[KitchenStation]] — Time a shared hotplate with exclusive tickets, heat changes, a cooked window and spoilage.
- [[PetFusion]] — Combine three matching companions into a higher tier while protecting locked and equipped pets.
- [[PetRoster]] — Equip a limited set of unique companions and aggregate their capped item bonuses.
- [[Ranch]] — Produce animal goods over elapsed time with limited feed and a storage cap.
- [[RecipeBook]] — Discover recipes by matching exact unordered ingredient multisets.
- [[RestaurantQueue]] — Seat waiting groups in the smallest free table that fits, with timeouts and early departures.

## Strategy

- [[TurnOrder]] — Advance a turn roster with timeouts, disconnects and stale-turn rejection.

## Survival

- [[FloodEscape]] — Run a rising hazard with warning, climb, pause and sudden-death phases.
- [[ResourceNode]] — Deplete mining or harvesting nodes with timed regeneration and a final break reward.
- [[ShrinkingRing]] — Sample a timed battle royale ring and measure damage outside its boundary.
- [[Survival]] — Drain hunger, hydration and health by elapsed time with partial-tick starvation.

## Tower defense

- [[GridPath]] — Find a shortest route on a bounded four-way grid and reject placements that seal the exit.
- [[TowerBattery]] — Run bounded server volleys with independent cooldowns and fresh target selection after each hit.
- [[TowerTarget]] — Select first, last, nearest or strongest enemies inside tower range.
- [[TowerUpgrades]] — Purchase branching upgrades with exclusive paths, cost tracking and a one-time sell refund.
- [[WaveDirector]] — Schedule waves by elapsed time with live-enemy caps, catch-up limits and intermissions.
- [[Waypoints]] — Convert distance along a polyline into a stable 3D path position.

## Tycoon

- [[Conveyor]] — Model drops as a time-ordered queue and process each upgrader at most once.
- [[FactoryShift]] — Credit powered machines for completed work intervals and settle time before buying more capacity.
- [[IdleIncome]] — Compute capped offline earnings with fractional carry and clock rollback protection.
- [[PlotClaims]] — Assign plots exclusively, track owners both ways and release a slot on departure.
- [[PowerGrid]] — Allocate limited power to connected machines in priority order, isolating disconnected circuits.
- [[ProductionLine]] — Advance a bounded crafting station with input consumption, output backpressure and capped catch-up.
- [[Tycoon]] — Buy machines through a prerequisite graph and calculate passive production.

## World

- [[DayNight]] — Derive game hour, day index and daylight intensity from an epoch and cycle length.
- [[DungeonKeys]] — Place ordered locks on a maze path and position each key on its accessible side.
- [[Expedition]] — Play a seeded dungeon from the first cell to the exit with server-checked moves, locks, keys and an end state.
- [[HeldProp]] — Fit a grip-authored prop to an R6 or R15 hand and remove the full assembly on unequip.
- [[InterestGrid]] — Index actors in sparse world cells and query nearby IDs with exact horizontal distance.
- [[Maze]] — Carve a connected rectangular maze with a reproducible spanning tree and a far exit.
- [[Mechanism]] — Move a fitted hinge or slider through the exact range recorded on a Crescent model.
- [[PropMotion]] — Animate fitted doors, gears, wheels, NPC limbs, hinges and turret pivots without accumulating drift.
- [[RoomBag]] — Choose compatible modular rooms by socket, weight, budget and repeat distance.
- [[Ropeway]] — Run a timed tram along a 3D guide cable with endpoint boarding windows and direction-aware cabin speed.
- [[SpawnDirector]] — Pick a free spawn far from opponents, danger sightlines and recent use.
- [[TrailGuide]] — Measure a 3D route, sample its tangent and find the nearest permitted point without jumping across switchbacks.
- [[Weather]] — Resolve deterministic weather cycles and smooth transitions from a shared epoch.
