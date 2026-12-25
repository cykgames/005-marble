# 005-marble — Level & Scene Redesign v1

Status: design proposal (no code changed yet). Author: game-design consult, 2026-12-25.
Scope: the 60 hand-written defs + the 240 generated defs (5 chapters × 48: gw/vd/ef/tr/av),
the Trail DSL, the biome/scenery/atmosphere stack. VFX pass in `fx/` and `effects/`
is explicitly out of scope — do not re-propose it.

Hard constraints (non-negotiable, from the brief):

- Godot 4.7.2, `gl_compatibility` renderer only. No SDFGI, no volumetric fog, no SSR,
  no projection lights, no new light nodes. `world/atmosphere.gd` already documents
  this ceiling; every proposal below stays inside it.
- Mobile 60 fps on a mid-range phone. Scenery stays MultiMesh-batched, mesh-only,
  no collision. No per-frame allocations in new code paths.
- APK budget: **+1 MB max**. Procedural geometry + small textures only. No asset packs.
- Trail DSL backward compatible: **additive methods only**. No signature changes, no
  renamed constants, no behaviour change to existing verbs. All 300 existing defs must
  keep building byte-identically unless a work package explicitly regenerates them.
- Tests must keep passing: `tools/headless_test.gd`, `tools/w1_polish_test.gd`,
  `tools/test_difficulty_tuning.py`, and the `tools/difficulty_probe.gd` UNREACHABLE
  baseline must not regress. Probe guardrails that new geometry must respect:
  gaps ≤ 4.0, steps ≤ 1.0 (apex ~1.4), walkable tops ≥ 2.0 wide (NARROW limit 1.6),
  ramps with rise/length ≥ 0.25 (probe assist threshold), kerbs 0.8 < 0.9 climbable
  threshold (`levels/trail.gd:_kerb`).

---

## 1. Diagnosis — why levels feel plain

### D1. The Trail can only draw axis-aligned rectangles

`levels/trail.gd` has exactly four headings (`AHEAD`/`SIDE`, quarter turns only).
`turn()` lays a square `width × width` pad and rotates the cursor 90°. Every stretch
is a `_slab()` — an axis-aligned box via `LevelBuilder.floor()`. There is no diagonal,
no curve, no arc, no spiral, no sustained climb or descent. Elevation exists only as
isolated events: `step()`, `drop()`, `ramp()`, `bounce()`, `fan()`, `cannon()`,
`glide()`. A level is therefore always a Manhattan polyline of flat slabs at a few
discrete heights, and the eye reads it as a spreadsheet, not a course. The 60
hand-written defs escape this only by dropping to raw `LevelBuilder` calls
(`levels/defs/first_roll.gd` hand-places walls/floors), which the generator cannot do.

### D2. The generator emits one skeleton 240 times

`tools/gen_levels.py:build_level()` assembles every generated level the same way:
`start()` → 3–5 segments sampled without replacement from the chapter pool → optional
checkpoint → optional secret (34%) → tier-2 trap / modulo power-up → `finish()` →
`b.scenery(seed)`. Each of the 35 recipes is the same sandwich: `run(3–4, 1)` +
one gimmick + `run(4–5, 1)` (see `rec_gap_hop`, `rec_ferry`, `rec_slalom`, …).
Consequences, all visible in the samples:

- `levels/defs/gw_20.gd`, `ef_35.gd`, `av_01.gd` are indistinguishable in shape:
  straight runs punctuated by single gimmicks, one `turn()` at most, no loops,
  no elevation arc, no set-piece.
- Tips repeat verbatim across the catalog ("Climb as you go", "Mind the gaps",
  "The platform will not wait") because each recipe carries one fixed hint string.
- Gold time is a linear formula (`8.0 + total_length / 5.0 + total_wait`), so
  pacing is uniform by construction — no breathers, no crescendos.
- Chapter pools overlap heavily: `ferry`, `gap_hop`, `zigzag`, `turn_loop`, `run`,
  `step_climb` appear in 4–5 chapters. Only Aurora Veil has chapter-unique recipes
  (`laser_mover`, `dark_crumbles`, `veil_glide`), and only 3 of them.

### D3. Scenery is a random ring on a flat plane, with no landmarks

`world/scenery.gd:_place_prop()` places every prop at a random bearing, outside the
course bounding box (`clear + 2.5` for low kinds, `+ 6.0` for tall kinds), at `y = 0`
always. There is:

- no hero landmark — nothing tall, unique, or placed deliberately (e.g. on the
  bearing toward the finish, so the player always has a "there" to roll toward);
- no near-field dressing — the ring starts past the bounds, so the first seconds
  of every level are bare slabs in a void;
- no verticality — props never sit below an elevated course or above it, even
  though `step`/`bounce`/`fan` levels climb several units;
- no parallax structure — one ring, one scale band (0.75–1.65), so distance reads
  as fog, not depth;
- no per-level identity beyond the seed — `structure_amount` only scales counts by
  `1.0 + amount / 40.0` (`Scenery.build()`).

The geometry recipes themselves are good (15 styles, batched, collision-free) — the
problem is placement grammar, not prop vocabulary.

### D4. Within a chapter, all 48 levels share one atmosphere

`tools/gen_levels.py` pins one biome per chapter (`glasshouse`, `jungle`, `ember`,
`tidal`, `aurora`). `Biome` (`world/biome.gd`) is a static resource: one sun
elevation/energy, one fog curve, one mote set, one palette. `LevelDef` adds only
three booleans/numbers: `dark`, `wind`, `gravity_scale` — and the generator sets
them by modulo (`av` always dark, `tr` low-gravity every 4th, `ef` high-gravity
every 5th). So a chapter is one mood repeated 48 times; the only variation is the
scenery seed. The other 10 biomes exist only in the 60 hand-written levels, and
`LevelBuilder.scenery_if_unplaced()` exists precisely because hand-written levels
predate scenery. Time of day and weather do not exist as concepts anywhere.

### D5. Gimmicks are used singly, and the interesting ones are under-used

`gimmicks/` has 24 types, but `Trail` exposes a subset, and the generator's 35
recipes use mostly one gimmick each. True combinations are rare: `laser_mover`,
`belt_crumble`, `fan_bridge`, `bounce_gap`, `ferry_pair` — 5 of 35. Power-ups are
sprinkled by index modulo (`av` FLARE every 3rd, `gw` GRIP every 4th, SHIELD only
if an arena happened to be sampled), not placed where they change a decision.
`portal`, `spinner`, `boost_pad`, `water_zone` are builder-only — no Trail verb,
no generator recipe — so generated players may never see them. Gimmicks also never
appear as scenery: a dormant fan or a broken bridge beside the course would cost
nothing (mesh-only) and would make the world feel inhabited.

### D6. No pacing structure: tier blocks, no acts, no finales

`gen_levels.py:tier_of()` is three flat blocks (indices 0–11 tier 0, 12–23 tier 1,
24–47 tier 2) plus `CHAPTER_BASE_TIER = [0, 1, 1, 1, 2]`. There is no teach → chain
→ twist → capstone arc inside a 12-level block, no chapter finale, no "signature
moment" level that a player remembers. Checkpoints appear only at tier 2 mid-level
(or tier 1 on 4-segment levels); secrets only 34% of the time. Every level starts
with `run(3, 1)` and ends with `finish()` on an identical 8-wide pad — the same
first and last three seconds, 240 times.

### D7. No orientation cues: the course floats in a void

Nothing in a level tells the player where they are or where they are going. The
finish pad is undressed, the start pad is undressed, scenery is random-bearing, and
the chase camera only looks backward along the path. A player who falls and
respawns at a checkpoint has no landmark to re-orient by. This is the cheapest
diagnosis to fix and the one players feel most: the world has no "there".

### D8. One surface language everywhere

`LevelBuilder._surface_material()` applies the same checkerboard shader to every
floor in every biome; biomes only recolour it and scale `surface_detail`. Walls,
kerbs and floors all read as the same material family. There is no per-chapter
floor treatment (e.g. glasshouse floors with seam lines, ember floors with heat
cracks) beyond the single `detail` scalar. This is a shader-parameter problem, not
an asset problem — see §3.4.

---

## 2. Level layout design

### 2.1 New Trail verbs (additive, probe-safe)

All new verbs are built from existing primitives (`b.floor`, `b.wall`, `b.ramp`,
`b.gem`, `way()`) so the route/waypoint system and the difficulty probe keep
working. No new physics, no new gimmick nodes.

| Verb | Signature | What it lays | Probe safety |
|---|---|---|---|
| `arc` | `arc(radius: float, sweep_deg: float, gems: int = 0)` | A curved stretch: overlapping square pads (`width × width`) stepped along a circular arc, each pad rotated by the local tangent via successive `turn`-like cursor moves approximated with 15° steps. Waypoints follow the arc. | Pads overlap by ≥ 50% so the probe's platform graph stays connected; each pad top is `width` wide (≥ 2.0). |
| `spiral` | `spiral(radius: float, turns: float, rise_per_turn: float)` | `arc()` repeated with a `step()`-equivalent rise per quarter turn (rise ≤ 1.0 per step, so probe apex rule holds). The signature "climb the tower" shape. | Rise per quarter ≤ 1.0; pads overlap as in `arc`. |
| `switchback` | `switchback(length: float, legs: int = 2)` | `turn` + `run` + `turn` repeated, producing a folded hairpin course that doubles back on itself. | Reuses `turn()`/`run()` verbatim. |
| `detour` | `detour(length: float, gems: int = 3)` | A loop that leaves the main line, runs parallel, and rejoins via a `turn` pair — a gem-rich optional-feeling loop that is actually on the route. | Route follows the loop; no branching cursor needed. |
| `climb` | `climb(total_rise: float, length: float)` | Sustained ascent: alternating `ramp()` (rise/length ≥ 0.25) and `step()` ≤ 1.0, kerbed throughout. Replaces the current "two isolated steps" pattern. | Ramp ratio rule enforced in the verb itself. |
| `descent` | `descent(total_fall: float, length: float)` | Mirror of `climb`: `drop()` + `ramp()` (negative rise) sequence with a landing pad. | Drops are probe-safe by definition. |
| `island_hop` | `island_hop(count: int, gap: float = 3.0, pad: float = 4.0)` | A chain of small square pads separated by gaps ≤ 4.0, with a gem on each pad. | Gap ≤ 4.0 enforced; pad ≥ 2.0 wide. |
| `vista` | `vista(size: float = 12.0, gems: int = 6)` | A wide open pad (like `arena` but no guards) placed at a local high point, with a gem ring and a `tip()` slot. The "look around" beat. | Reuses `arena()` geometry minus guards. |
| `overlook` | `overlook()` | Marker only: records the current cursor as a landmark anchor for `Scenery` (see §3.1). No geometry. | None — pure metadata. |

Implementation notes:

- `arc`/`spiral` need a cursor that can hold a fractional heading. Add a private
  `_heading_f: float` (degrees) used only by the new verbs; the existing integer
  `heading` stays authoritative for all legacy verbs. `pt()` gains an internal
  `_pt_f(ahead, side)` helper using `Vector3` trig; legacy `pt()` is untouched.
- Waypoints: `arc` emits one `way()` per pad centre with the existing `"s6"`-style
  speed hint, so the headless test bot follows curves without a new route format.
- `overlook()` writes `b.landmark_anchor = at` (new `LevelBuilder` var, default
  `Vector3.INF`). `Scenery.build()` reads it if present. Zero cost when unused.

### 2.2 Generator changes (recipes, not rewrites)

- **New recipes** (each a `rec_*` function in `tools/gen_levels.py`, same
  `(lines, length, wait, hint)` contract): `arc_run`, `spiral_climb`,
  `switchback_run`, `detour_loop`, `island_chain`, `vista_stop`, `climb_run`,
  `descent_run`. 8 new recipes → 43 total. All respect the existing guardrails
  (gaps ≤ 4.0, steps ≤ 1.0, widths ≥ 2.0) and return honest `length`/`wait` so
  gold/silver stay calibrated.
- **Novelty tracking**: `build_level()` already samples without replacement per
  level. Extend it chapter-wide: keep a `used_verbs` counter per chapter and bias
  sampling toward verbs not yet used in the chapter (weighted `rng.choices`
  instead of `rng.sample` when a verb's chapter count is below the chapter mean).
  This kills the "ferry in every third level" feel without breaking determinism
  (seeded RNG, same stream discipline as today).
- **Combination recipes** (see §4.1): 8 two-gimmick recipes added to the pools,
  gated to tier ≥ 1 so tier 0 stays single-verb teaching.
- **Chapter-unique verbs**: give each chapter 2 recipes no other chapter has
  (Aurora already has 3; Glassworks gets `prism_arc` = arc + ice, Verdant Deep
  gets `canopy_spiral`, Ember gets `forge_climb`, Tidal gets `reef_islands`).
  These are thin wrappers over the new verbs with chapter-flavoured hints.

### 2.3 Chapter pacing: four acts per 12-level block

Replace the flat tier blocks with an act structure inside each 12-level block
(tier still derives from block index, so difficulty monotonicity is preserved):

| Act | Levels in block | Rule |
|---|---|---|
| 1 — Teach | 1st | Exactly one new verb (novelty-tracked), no conditions, checkpoint-free, secret guaranteed. |
| 2 — Chain | 2nd–3rd | Two verbs from the chapter pool, one combination recipe allowed. |
| 3 — Twist | 4th–6th | A known verb + a condition (wind / gravity / dark) or a combination recipe. |
| 4 — Capstone | 7th–12th | Longer (5–6 segments), one set-piece segment (§2.4), checkpoint mid-level. |

`CHAPTER_BASE_TIER` stays as-is; acts only change *which* recipes and conditions
are eligible, never the probe guardrails. Gold time keeps the linear formula but
gains a `+2.0` capstone bonus so capstones don't feel rushed.

### 2.4 Signature moments (set-pieces)

One per chapter finale (level 48) plus one mid-chapter (level 24), hand-authored
as defs, not generated — they are the levels players screenshot and remember.
Each is built from existing gimmicks chained in a way no recipe does:

1. **Glassworks — "Prism Spiral"**: `spiral()` up a glass tower, ice on the
   upper turns, finish on a vista pad. Teaches arc + climb in one level.
2. **Verdant Deep — "Canopy Drop"**: `climb()` through jungle, then a long
   `descent()` + `glide()` over the canopy, landing in an arena.
3. **Ember Foundry — "Forge Run"**: `climb()` + `fan()` chain + `bridge_race`
   under high gravity, finish on a vista with ember motes.
4. **Tidal Reef — "Low Tide Islands"**: `island_hop()` chain at low gravity,
   `jet()` between islands, finish on a harbour vista.
5. **Aurora Veil — "Veil Spiral"**: dark `spiral()` with `laser_mover` on the
   turns and a `turntable` at the top; the only level where the landmark
   (§3.1) is visible from the start pad.

Set-pieces are hand-written defs in `levels/defs/` (like the 60), inserted into
`LevelCatalog.SCRIPTS` order is **not** changed — instead, levels 24 and 48 of
each chapter are generated *from* a set-piece template in `gen_levels.py`
(`SETPIECES` dict keyed by prefix), so regeneration stays deterministic and the
catalog arithmetic (`GENERATED_PER_CHAPTER = 48`) is untouched.

---

## 3. Scene / scenery design

### 3.1 Per-biome landmark system

One hero landmark per biome, placed deterministically, always visible from the
start pad. This fixes D7 (orientation) and D3 (no landmarks) in one move.

- `world/scenery.gd`: add a `LANDMARKS` table keyed by `Biome.SceneryStyle`:
  each entry is a builder function (reusing `_put`/`_tree`/`_arch` primitives)
  plus a scale (2.5–4.0× a normal prop) and a preferred bearing rule.
- Placement: bearing = direction from course centre toward the finish pad
  (passed into `Scenery.build()` via a new `finish_pos` parameter; `LevelBuilder.scenery()`
  already knows `bounds` and can pass `finish.position`). Distance: `clear + 14`
  along that bearing, so it reads as a destination, not a neighbour.
- Landmark roster (all from existing unit meshes — box/cylinder/cone/sphere/torus/quad/capsule):

  | Biome | Landmark | Built from |
  |---|---|---|
  | Glasshouse (PRISM) | Prism tower: stacked translucent shards on a column | `column` + `shard` ×3, accent glow |
  | Jungle (JUNGLE) | Giant canopy tree, 2× normal scale | `_tree(wide)` at size 2.2 |
  | Ember (FORGE) | Forge chimney with glow cap + gantry | `smokestack` + `gantry`, accent cap |
  | Tidal (HARBOUR) | Lighthouse: striped column + glowing lamp | `column` + `rod` lamp |
  | Aurora (CURTAIN) | Veil pillar: tall translucent curtain quad + rod | `veil` quad + `rod` |
  | Meadow (GARDEN) | Stone arch, 2× scale | `_arch` at size 2.0 |
  | Desert (MESA) / Canyon (CANYON) | Mesa / hoodoo cluster | existing kinds at size 2.5 |
  | Moon (MONOLITH) / Night (BEACON) | Monolith / beacon tower | existing kinds, accent tip |
  | Storm (DEBRIS) | Wreckage spire, tilted | `shard` + `column`, tilted |
  | Reef (CORAL) | Coral spire cluster | `coral` ×3 at size 2.0 |
  | Industry (INDUSTRY) | Gantry crane silhouette | `gantry` at size 2.2 |
  | Orchard (ORCHARD) | Orchard tree row marker | `_tree` ×3 in a line |

- `scenery_stats()` gains a `"landmark"` key so `w1_polish_test.gd` can assert
  every biome builds exactly one landmark. Probe-invisible (mesh-only, no
  collision) — same guarantee as all scenery.

### 3.2 Density tiers and vertical placement

Replace the single random ring with three bands in `_place_prop()`:

- **Near band** (low kinds only): `clear + 1.5` to `clear + 5`. Bushes, flowers,
  scree, kelp — the "grounded" layer that ends the bare-moat look.
- **Mid band** (all kinds): `clear + 6` to `clear + 18` (current behaviour).
- **Far band** (tall kinds only, scale 1.6–2.2): `clear + 20` to `clear + 40`.
  Skyline silhouettes that fog softens into depth (parallax by scale + fog, no
  extra draw calls — same MultiMesh batches).

Verticality: `Scenery.build()` gains a `ground_y` parameter (course minimum Y
from `bounds.position.y`, passed by `LevelBuilder.scenery()`). Props in the near
band sit at `ground_y`; far-band props sit at `ground_y - 2` to `ground_y + 2`
(random), so elevated courses get scenery *below* them and low courses get
hills. Floating kinds (`island`, `shard`, `disc`) keep their current air placement.

Density dial: `Biome.structure_amount` already scales counts; add a per-level
density tier derived from the seed (`seed % 3` → sparse / normal / lush, scaling
counts ×0.7 / ×1.0 / ×1.3). Same biome, three skyline densities — breaks the
"48 identical skylines" feel at zero asset cost.

### 3.3 Weather and time of day (no new resources)

`Biome` stays a static `.tres`. Variation comes from two new `LevelDef` fields
with safe defaults, applied as multipliers in `Atmosphere.apply()`:

- `tod: int` — 0 NOON (default, current behaviour), 1 DAWN, 2 DUSK, 3 NIGHT.
  Multiplier table applied to `sun_elevation`/`sun_energy`/`exposure`/`fog_density`
  (e.g. DUSK: elevation −25°, energy ×0.7, exposure ×0.9; NIGHT: elevation −10°,
  energy ×0.25, exposure ×0.8). `dark = true` remains the hard-night flag; `tod`
  is the soft version. No new lights — the existing `DirectionalLight3D` is
  re-angled only.
- `weather: int` — 0 CLEAR (default), 1 MIST (fog_density ×1.6, fog_near ×0.7),
  2 ASH/SPRAY (mote_amount ×1.5, mote colour lightened, fog_density ×1.2).
  Implemented by scaling the values `Atmosphere.apply()` already writes; the
  `.tres` files are untouched.

Generator: assign `tod`/`weather` by act (§2.3) — Teach = NOON/CLEAR, Twist =
DUSK or MIST, Capstone = chapter-flavoured (Aurora capstones NIGHT, Ember
capstones ASH). This gives each chapter a visible mood arc across its 48 levels
without touching a single `.tres`.

### 3.4 Surface variety without new assets

`LevelBuilder._surface_material()` already takes a `detail` scalar from
`Biome.surface_detail`. Extend it with two shader parameters that already exist
in `world/surface.gdshader`'s recipe family (verify names at implementation
time; if absent, add two `uniform` floats — no texture work):

- `seam_amount`: biome-driven grout/seam emphasis (glasshouse high, jungle low).
- `crack_amount`: biome-driven crack/heat-line emphasis (ember high, meadow 0).

Both default to the current shader defaults, so every existing level renders
identically until a biome opts in. Set values in the 5 chapter biomes only
(`glasshouse`, `jungle`, `ember`, `tidal`, `aurora`) — the other 10 biomes keep
their current look. This is a `.tres` + one function change, not an art pass.

---

## 4. Gimmick design

### 4.1 Combination recipes (8 new, tier ≥ 1)

Each is a `rec_*` in `tools/gen_levels.py` chaining two existing Trail verbs,
with the probe-assist reasoning noted (the generator's header already documents
this discipline):

| Recipe | Chain | Why it works |
|---|---|---|
| `ice_laser` | `ice()` + `lasers()` on the same stretch | Ice keeps speed; lasers force timing. Both probe-safe singly. |
| `belt_crumble` | `belt()` + `crumbles()` | Belt carries you onto falling tiles — already exists; promote to all chapters. |
| `fan_gap` | `fan()` over a `gap()` | Fan is a probe assist; gap ≤ 4.0. |
| `mover_laser` | `mover()` + `lasers()` | Aurora's `laser_mover` generalised. |
| `mud_patrol` | `mud()` + `patrol()` | Slow surface + moving hazard = positioning puzzle. |
| `beam_wind` | `beam()` + level `wind` | Narrow + push; only in Twist act. |
| `turntable_arena` | `turntable()` into `arena()` | Spin exit into a guard ring. |
| `cannon_glide` | `cannon()` + `glide()` | Two assists chained; long flight, vista landing. |

### 4.2 Rarity tuning

- Weighted pools: `build_level()` switches from `rng.sample(pool, n)` to
  `rng.choices(pool, weights=..., k=n)` with per-recipe weights (common verbs
  1.0, combination recipes 0.6, chapter-unique 0.8). Sampling without replacement
  is preserved by rejection on duplicates (same determinism discipline).
- Novelty tracking (§2.2) guarantees every pool verb appears at least twice per
  chapter — no more "ferry in 30 levels, arena in 2".
- Power-ups become *placed*, not modulo: Teach act gets none; Chain act gets a
  power-up on the segment that introduces a hazard (SHIELD before arena/patrol,
  GRIP before ice/beam, FLARE before dark segments); Capstone gets one
  counter-play power-up (e.g. MAGNET before a gem ring). Implement as a
  post-pass in `build_level()` that inspects `names` and inserts `t.power(...)`
  after the relevant segment — deterministic, no RNG stream change.

### 4.3 Gimmick-as-scenery

`LevelBuilder` gains `decor(kind, at, yaw)` wrappers that build the *visual*
half of a gimmick (fan blades, cannon barrel, bridge segments, portal ring)
with no `CollisionObject3D`, no `Area3D`, no script — pure `Mats` meshes.
`Scenery` calls `decor()` for 2–4 dormant props per level in the near band
(e.g. a broken bridge beside a `bridge_race` level, an idle fan beside a
`fan_lift` level). The world starts to feel like a place where these things
live, not a test rig. Probe-invisible by construction (no collision), and
`scenery_stats()` reports a `"decor"` count for the test.

### 4.4 Builder-only gimmicks get Trail verbs

`portal`, `spinner`, `boost_pad`, `water_zone` have no Trail verb today.
Add thin verbs (`portal_pair()`, `spinner()`, `boost()`, `water()`) following the
existing pattern (place via builder, add waypoints, move cursor). Two new
recipes (`portal_run`, `boost_run`) enter the pools at tier ≥ 1. This is
additive and keeps the "24 gimmick types" claim honest in generated content.

---

## 5. Implementation plan

Order matters: verbs first (everything else depends on them), scenery second
(probe-invisible, low risk), generator last (regeneration is the risky step).
Each work package lists files, effort, and the test gate that must pass before
the next package starts.

### WP0 — Baseline capture (0.5 day, no code)

- Run `tools/difficulty_probe.gd` over all 300 levels; record the UNREACHABLE
  baseline (count + level ids) and the `headless_test.gd` pass list.
- Run `python tools/gen_levels.py --dry-run` and save the VERIFY output.
- **Gate**: baseline files committed under `docs/design/baseline_v1/`. Every
  later package diffs against this.

### WP1 — Trail verbs (2–3 days)

- Files: `levels/trail.gd` (new verbs + `_heading_f`/`_pt_f` helpers),
  `levels/level_builder.gd` (`landmark_anchor` var only).
- No def changes. Hand-write 3 exemplar defs using `arc`/`spiral`/`climb`
  (not in the catalog yet — test-only defs under `levels/defs/` with a
  `test_` prefix, excluded from `LevelCatalog`).
- **Gate**: `headless_test.gd` passes on the exemplars; probe reports no new
  UNREACHABLE on exemplars; all 300 existing defs still build (probe sweep
  identical to WP0 baseline).

### WP2 — Scenery: landmarks, bands, density tiers (2 days)

- Files: `world/scenery.gd` (`LANDMARKS`, three bands, `ground_y`, density
  tiers), `levels/level_builder.gd` (`scenery()` passes `finish_pos`/`ground_y`),
  `tools/w1_polish_test.gd` (assert one landmark per biome, `scenery_stats`
  keys).
- **Gate**: probe sweep identical to baseline (scenery is collision-free by
  construction — this gate proves it); `w1_polish_test.gd` passes; visual spot
  check on one level per chapter biome.

### WP3 — Atmosphere: tod + weather (1 day)

- Files: `levels/level_def.gd` (`tod`, `weather` fields, defaults 0),
  `world/atmosphere.gd` (multiplier tables), `world/biome.gd` (no change —
  defaults preserve current rendering).
- **Gate**: a level with `tod = 0, weather = 0` renders identically (screenshot
  diff vs WP0); `headless_test.gd` passes.

### WP4 — Surface variety (0.5 day)

- Files: `levels/level_builder.gd` (`_surface_material` passes two new params),
  `world/surface.gdshader` (two uniforms, defaults = current look),
  5 chapter `.tres` files (`seam_amount`/`crack_amount` values).
- **Gate**: non-chapter biomes render identically; chapter biomes visibly
  distinct in a screenshot pair.

### WP5 — Generator: recipes, acts, novelty, set-pieces (3–4 days)

- Files: `tools/gen_levels.py` only (new `rec_*`, act table, novelty tracking,
  weighted sampling, power-up post-pass, `SETPIECES` for levels 24/48,
  `tod`/`weather` assignment).
- Regenerate all 240 defs. This is the only package that rewrites existing
  defs — do it last, in one commit, with the WP0 baseline diff attached.
- **Gate**: `gen_levels.py --dry-run` VERIFY lines all green (0 intra-level
  repeats, av-unique recipes present, secrets/tips present, distinct titles);
  probe sweep UNREACHABLE count ≤ WP0 baseline (no new unreachable levels);
  `headless_test.gd` full pass; `test_difficulty_tuning.py` passes.

### WP6 — Gimmick-as-scenery + builder-only verbs (2 days)

- Files: `levels/level_builder.gd` (`decor()` wrappers), `world/scenery.gd`
  (decor placement), `levels/trail.gd` (`portal_pair`, `spinner`, `boost`,
  `water`), `tools/gen_levels.py` (2 new recipes — requires a second, small
  regeneration; keep it separate from WP5's commit).
- **Gate**: probe sweep identical to WP5 result; `scenery_stats` decor count > 0
  on sampled levels; headless pass.

Total: ~11–13 working days, one engineer. WP1–WP4 are independently shippable
and each improves the game on its own; WP5 is the big visible win; WP6 is polish.

### Risk register

| Risk | Mitigation |
|---|---|
| `arc`/`spiral` pads create probe false positives (UNREACHABLE) | Overlap ≥ 50%, pad width = `width` (6.0), waypoints per pad; WP1 gate blocks on any new UNREACHABLE. |
| Regeneration changes gold/silver times players already beat | WP5 recomputes from the same formula + capstone bonus; star thresholds only get *easier* on capstones. Save keys are level ids, unchanged. |
| Landmark occludes the course from the chase camera | Landmark distance `clear + 14` and bearing toward finish (away from camera); WP2 visual gate per biome. |
| `tod`/`weather` multipliers make a level unreadable | Multipliers are conservative (energy ≥ 0.25×, fog ≤ 1.6×); NIGHT only via existing `dark` flag or Aurora capstones. |
| APK growth from new shader uniforms / decor meshes | Zero new textures; decor reuses `Mats` shared meshes. Expected APK delta: < 50 KB. |
| `rng.choices` changes the RNG stream and reshuffles all levels | Accepted — WP5 is a full regeneration anyway; determinism (same seed → same output) is preserved, which is what the tests check. |

---

## 6. What this deliberately does not do

- No new gimmick physics, no new power-up kinds, no new enemy AI. The 24
  gimmick types are enough; the problem was usage, not inventory.
- No new biomes. 15 is plenty; the fix is making the 5 chapter biomes vary
  *within* themselves (tod/weather/density) instead of adding a 16th.
- No hand-authoring all 240 levels. The generator stays the engine; hand
  authorship is reserved for the 10 set-pieces and the 60 existing defs.
- No VFX rework. `fx/` and `effects/` are done; this document touches only
  layout, scenery placement, atmosphere multipliers, and generator structure.
- No changes to `LevelCatalog` ordering, page titles, or save format. Unlock
  order and star records are untouched.

## Appendix — file map for implementers

| Concern | File(s) |
|---|---|
| Trail DSL | `levels/trail.gd` |
| Builder / surfaces / scenery entry | `levels/level_builder.gd` |
| Level fields | `levels/level_def.gd` |
| Catalog / unlock order | `levels/level_catalog.gd` |
| Generator | `tools/gen_levels.py` |
| Scenery recipes & placement | `world/scenery.gd` |
| Biome resource | `world/biome.gd`, `resources/biomes/*.tres` |
| Atmosphere application | `world/atmosphere.gd` |
| Surface shader | `world/surface.gdshader` |
| Probe (do not weaken) | `tools/difficulty_probe.gd` |
| Headless / polish tests | `tools/headless_test.gd`, `tools/w1_polish_test.gd` |
| Tuning tests | `tools/test_difficulty_tuning.py` |
