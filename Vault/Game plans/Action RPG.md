---
tags: ["guide","rpg","skills","abilities","weapons","combat","experience","equipment"]
summary: "Build one satisfying ability with a cost, a readable counter and a reason to recover."
---
# Action RPG

Build one satisfying ability with a cost, a readable counter and a reason to recover.

Open [[StrikeCast]] for the integrated example. Resolve one timed melee swing with reach, facing, friendly-fire, obstacle and repeated-contact checks.

## Action
Reserve server-owned stamina, check [[Cooldowns]] and evaluate the attack phase. Use [[ChargeCast]] for bounded hold time and [[HitWindow]] to limit repeated contacts. Resolve [[Parry]], [[Damage]] and [[StatusEffects]] in a documented order. Record contributions with [[DamageLedger]] before finalizing a defeat.
## Growth
Spend [[Experience]] through a bounded progression curve. Recompute [[SetBonuses]] from the actual equipment on a change. Rebuild [[TalentTree]] effects from selected nodes so a respawn cannot stack the same bonus.
## Tests
Switch equipment during a charge, attack through a wall, interrupt recovery and defeat a target with a periodic effect. Verify one reward per defeat and a clear visual answer to a denied cast.

See [[Combat telegraphs]], [[Timed actions]] and [[Game plans]].
