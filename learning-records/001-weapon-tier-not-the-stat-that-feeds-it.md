# 001 — On a low-coefficient weapon, tier is the lever, not the stat that feeds it

**Date:** 2026-09-01
**From:** run `20260901T171408Z-character_hiker` (Danger 3, wave 10), with
`20260901T165156Z-character_hiker` and `20260901T170207Z-character_hiker` for contrast

## What I believed

My read of the run was: "Attack speed too low, focused on side satistic too early,
taking too much damage not enough HP, not enough melee damage." Four causes, and
every one of them a stat line. The implied model is that a stalling run is a run
that under-bought some stat, so the fix is to find which stat and buy more of it.
Speed and Harvesting I filed as the side statistics that had stolen the gold.

## What the data said

Two things, both against me.

**The stats I named were the ones I already had the most of.** Compared with the
two Danger 5 hiker runs an hour earlier, run `171408Z` ended with the highest max
HP (50 vs 43 and 30), the most armor (7 vs 3 and 0) and the most Melee Damage
(+29 vs +15 and +9) — and produced the least damage of the three, a tier of
Danger lower. More HP and more melee did not buy a later wave.

**The hiking stick barely reads Melee Damage.** From `data/weapons.json`
(patch 1.1.12.0.beta-3), `weapon_hiking_stick_*`:

| tier | base damage | cooldown | melee scaling | range scaling |
| --- | --- | --- | --- | --- |
| II | 18 | 45 | 0.5 | 0.12 |
| III | 24 | 40 | 0.5 | 0.15 |
| IV | 30 | 35 | 0.5 | 0.20 |

At 0.5, my +29 Melee Damage was worth ~14 damage a hit. Tier III → IV is +25%
base damage, a 40 → 35 cooldown, *and* a better Range coefficient — for 130 gold.
Three of my six sticks were still tier II when I died, and none of the three runs
today ever reached tier IV.

The curve dates the stall precisely: damage per wave went 4181 → 6644 (+59%) →
6879 (+3.5%), while items held went 13 → 16 → 19 → 22. The buying never stopped;
the damage did. Gold went to cake ×3 (+3 max HP, −1% Damage each), corrupted
shard ×2 and goat skull ×2 while the weapons stood still.

**And Speed was not a side statistic here.** `data/characters.json` gives Hiker
gold every 5 steps, +1 max HP every 80 steps, +10% Speed stat gains, and −50%
gold drops. Walking is the economy and the health bar. The 50 max HP I ended with
was mostly walked for, not bought.

See `docs/research/stat-mechanics.md` for how flat damage stats enter through a
per-weapon coefficient before % Damage multiplies, and
`docs/research/weapon-classes.md` for the Support set bonus that supplied most of
the ~40 Harvesting I thought I had chosen.

## What I now believe

A weapon's scaling coefficient decides whether its stat is worth buying. At 0.5
per point, the stat is a top-up; the tier is the lever, because a tier raises base
damage, attack rate and the coefficients all at once. Before blaming a stat for a
flat damage curve, check what the weapon actually converts that stat at, and check
whether the tiers were bought first.

Read on Hiker specifically: Speed is not a comfort stat, it is the gold and HP
engine, and −50% gold drops means the gold that does arrive should go to weapon
tiers before item stats.

This is contradicted if a future hiker run reaches six tier IV sticks by wave 10
and still stalls there — in which case the constraint was never the weapon.
