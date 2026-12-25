# 005-marble — Level & Scene Redesign v2

Status: implementation-ready proposal (no code changed yet). Supersedes
`level_scene_redesign_v1.md`. Author: harsh self-review of v1 against the
actual code, 2026-12-25.

Scope: the 60 hand-written defs + the 240 generated defs (5 chapters × 48:
gw/vd/ef/tr/av), the Trail DSL, the biome/scenery/atmosphere stack. VFX in
`fx/` and `effects/` is out of scope, as in v1.

Verified this session (2026-12-25, working tree clean except `docs/design/`):

- `python tools/test_difficulty_tuning.py` → `RESULT=PASS fails=0/30`.
- `python tools/gen_levels.py --dry-run` → VERIFY green: 0 intra-level
  repeats, av-unique `['dark_crumbles', 'laser_mover', 'veil_glide']`,
  secret kinds `{behind: 21, below: 26, side: 26, guard: 15}`,
  648 in-level tips, 240/240 distinct titles.
- `tools/difficulty_probe.gd` was **not** run this session. WP0 must run it
  and record the UNREACHABLE baseline before any code changes. Do not quote
  a baseline count from v1 — v1 never measured one.

---

## 0. Corrections to v1 (re-verified against code)

Every claim below was checked in the file named. "v1 said" is quoted or
paraphrased from v1; the correction is what the code actually does.

| # | v1 claim | Correction (evidence) |
|---|---|---|
| C1 | Probe guardrails: gaps ≤ 4.0, steps ≤ 1.0, ramps rise/length ≥ 0.25 (probe assist threshold) | **Fabricated / conflated.** 4.0 and 1.0 are *generator* conventions (`gen_levels.py:rec_gap_hop` caps gap at 4.0, tier 0 ≤ 3.0; `rec_step_climb` rise 0.8/1.0). The probe has **no 0.25 anywhere** and does not model ramps as slopes (header limitation, `difficulty_probe.gd:75`). Real probe constants: `WIDE_GAP_LIMIT 6.5` (WARN only), `PAIR_SCAN 10.0`, `NARROW_LIMIT 1.6` (only for tops with thickness ≥ 0.9), `TALL_STEP` limit = `apex * 0.96`, reach/apex gravity-scaled from `player/marble.gd` (`difficulty_probe.gd:35-51, 97-105`). Ramps are detected only as tilted `BoxShape3D`s (`basis.y · UP < 0.985`) in `_collect_assists` (line 527). |
| C2 | D3: scenery is "one ring, one scale band", no near-field dressing | **Wrong.** `_place_prop` already has two bands: low kinds at `clear + 2.5`, tall kinds at `clear + 6.0` (comment "Two bands instead of one", `scenery.gd:152-163`). Scale 0.75–1.65 and `y = 0` base are correct, but `FLOATING_KINDS` (`island`, `shard`, `disc`) get air placement inside the match arms, so "y = 0 always" is overstated. §3.2 is therefore "add a far band + vertical reference", not a from-scratch fix. |
| C3 | D2: "Every level starts with `run(3, 1)`" | **Wrong.** `rec_run` is a plain `run(8–12)`; `ice_lane`/`ice_turn` start with `ice()`. Most recipes do open `run(3, 1)`, and every generated level opens with `t.start()` (a 9.0-long pad) then `t.finish()` (8.0-wide pad, rails off). The "identical first/last three seconds" feeling is real; the literal claim is not. |
| C4 | §2.1 `arc`: pads "rotated by the local tangent via successive `turn`-like cursor moves"; `pt()` gains `_pt_f` | **Mechanism wrong.** `LevelBuilder.floor()` is axis-aligned only. Rotation requires `LevelBuilder.box(center, size, surface, yaw_degrees)` (exists, `level_builder.gd:132-141`). `way()`/`pt()` take ahead/side offsets from the integer `heading`, so arc waypoints must be appended to `b.route` directly (as `arena()` already does, `trail.gd:455-458`), not via `way()`. The probe *does* handle rotated boxes: `_world_aabb` transforms all 8 corners (`difficulty_probe.gd:431-500`), so a rotated pad becomes an inflated AABB — see §3. |
| C5 | §3.3: tod/weather "applied as multipliers in `Atmosphere.apply()`" | **Plumbing wrong.** `Atmosphere.apply(environment, biome, sun)` takes no `LevelDef` (`atmosphere.gd:38`); `game.gd:123` calls `_level.biome.apply(environment, _sun)` and handles `dark` separately (lines 144, 595). tod/weather need a new entry point called from `game.gd` after `biome.apply`. Also `mote_amount` is written by `LevelBuilder._add_motes`, not by Atmosphere — weather cannot scale motes from Atmosphere. |
| C6 | §3.4: `seam_amount`/`crack_amount` "already exist in `surface.gdshader`'s recipe family (verify names)" | **Absent.** The shader has only `jitter_amount`, `grain_amount`, `bevel_width`, `bevel_light`, `detail_tex`, `detail_amount` (`surface.gdshader:31-43`). WP4 must add shader code, not just uniforms. `_surface_material` currently takes only a `detail` scalar (`level_builder.gd:655-680`). |
| C7 | §2.4 set-pieces: "hand-authored as defs, not generated" **and** "generated from a `SETPIECES` template in `gen_levels.py`" | **Contradictory.** Pick one: v2 generates levels 24/48 from templates in `gen_levels.py` (deterministic, catalog arithmetic untouched). Hand-authoring 10 defs that regeneration overwrites is incoherent. Also `bridge_race` is a recipe name, not a Trail verb; the Aurora set-piece claim "only level where the landmark is visible from the start pad" is false — the landmark is per-biome, so all 48 Aurora levels get it. |
| C8 | §2.3 acts: Capstone = "Longer (5–6 segments)" while "acts only change which recipes and conditions are eligible" | **Impossible as written.** `segment_count = [3, 4, 5][tier]` (`gen_levels.py:497`) is constant within a 12-level block. Capstone length requires an explicit `segment_count` override by act. Gold time self-calibrates from `total_length`, so this is safe — but it must be stated. |
| C9 | WP1: test-only defs under `levels/defs/` with `test_` prefix, "excluded from `LevelCatalog`" | **Breaks the test suite.** `test_difficulty_tuning.py` asserts `len(defs) == 300` and per-prefix counts (lines 227-234). Any extra file in `levels/defs/` fails 2 of the 30 checks. Exemplars go in `tools/test_defs/` (outside `levels/defs/`), loaded by a dedicated test scene, never by `LevelCatalog`. |
| C10 | §4.1: `belt_crumble` "already exists; promote to all chapters" | **Half wrong.** `rec_belt_crumble` exists and is already in **two** pools (`vd` and `ef`, `gen_levels.py:60, 78`). Promotion means adding it to gw/tr/av only. `fan_gap` as written is not implementable from `fan()` (which lays its own 6.0 slab and raises `at.y`); it needs a new composition. `cannon_glide` chains two trajectories the probe explicitly does not model (header limitation) — expect UNREACHABLE false positives; gate it to set-pieces or accept and document. `beam_wind` cannot be a recipe: `wind` is a `LevelDef` field, set in `build_level`'s condition block, not per segment. |
| C11 | §4.3: "`LevelBuilder` gains `decor()` wrappers … `Scenery` calls `decor()`" | **Dependency inverted.** `Scenery.build(parent, biome, seed, span, center)` has no builder reference (`scenery.gd:89-92`). Decor must be built Scenery-side from its own `_put` unit meshes, not via builder gimmick methods (`b.fan()`/`b.cannon()` create script nodes with behaviour). |
| C12 | Counts: "35 recipes", "24 gimmick types", "5 of 35 combinations" | **Off by one / unverified.** There are **36** `rec_*` functions and 36 `RECIPES` entries (`gen_levels.py:386-405`); combinations are 5 of 36 (`belt_crumble`, `bounce_gap`, `fan_bridge`, `ferry_pair`, `laser_mover`). `gimmicks/` has **26** `.gd` files, including infrastructure (`checkpoint`, `finish_pad`, `gem`, `secret_diamond`, `power_up_pickup`) — "24 gimmick types" is not a code fact. v2 says "26 gimmick scripts" and names the ones it touches. |

Confirmed correct in v1 (no change needed): 60 hand + 240 generated,
5 × 48, prefixes/biomes; Trail's four headings, `turn()` `width × width`
pad, `_slab` via `floor()`, `_kerb` 0.8 < 0.9 probe thickness filter;
`width` default 6.0; `finish()` 8-wide; scenery collision-free + MultiMesh
batched, `structure_amount` scale `1.0 + amount / 40.0`; `LevelDef` has
only `dark`/`wind`/`gravity_scale`; `Biome` is a static `.tres` with 15
`SceneryStyle`s; `tier_of` blocks + `CHAPTER_BASE_TIER = [0, 1, 1, 1, 2]`;
`rng.sample` without replacement; secret probability 0.34; checkpoint
tier 2 mid / tier 1 (always 4 segments); gold `8.0 + total_length / 5.0 +
total_wait`, silver `gold * 1.6`; power-ups by modulo (av `% 3` FLARE,
gw `% 4 == 1` GRIP, arena → SHIELD); av always dark, tr `% 4 == 2`
gravity 0.75, ef `% 5 == 3` gravity 1.2; av-unique recipes = 3;
`portal_pair`/`spinner`/`boost_pad`/`water` are builder-only (no Trail
verb); `first_roll.gd` does hand-place raw `b.floor`/`b.wall` calls;
`test_difficulty_tuning.py` is 30 checks; `project.godot` is
`gl_compatibility` on desktop and mobile.

---

## 1. Hard constraints (restated with corrected probe facts)

- Godot 4.7.2, `gl_compatibility` only. No SDFGI, volumetric fog, SSR,
  projection lights, or new light nodes. `world/atmosphere.gd` documents
  this ceiling; every proposal stays inside it.
- Mobile 60 fps mid-range. Scenery stays MultiMesh-batched, mesh-only, no
  collision. No per-frame allocations in new code paths.
- APK budget: **+1 MB max**. Procedural geometry + small textures only.
  (v1's "< 50 KB" estimate is unmeasured — treat as a target, verify at
  export, not a fact.)
- Trail DSL backward compatible: **additive methods only**. No signature
  changes, no renamed constants, no behaviour change to existing verbs.
  All 300 existing defs keep building unless a WP explicitly regenerates
  them (WP5 only).
- Tests must keep passing: `tools/headless_test.gd`,
  `tools/w1_polish_test.gd`, `tools/test_difficulty_tuning.py` (30 checks),
  and the `tools/difficulty_probe.gd` UNREACHABLE baseline must not
  regress. **UNREACHABLE is a hint, not a verdict** (probe header): it
  does not model fan lift arcs, ramp slopes, cannon/portal trajectories,
  or PLANE flight. New geometry must be judged against the *measured*
  WP0 baseline, not against zero.

Probe facts new geometry must respect (from `difficulty_probe.gd`):

| Fact | Value / rule | Source |
|---|---|---|
| Jump reach / apex | Gravity-scaled from `player/marble.gd`: reach ≈ 9.0, apex ≈ 1.4 at `gravity_scale` 1.0; `REACH_MARGIN 0.9` | `_jump_budget`, `_jumpable` |
| BFS edge | `_jumpable`: `step > apex` → only an assist within `ASSIST_RADIUS 5.0` of the gap midpoint saves it; else `gap ≤ reach` (airtime-based) or assist | `_jumpable` (line 809) |
| TALL_STEP | Pairwise, informational: `gap < 2.5` and `step > apex * 0.96`, both tops thickness ≥ 0.9, no assist | `_analyse` |
| NARROW | Top with thickness ≥ 0.9 and `min(size.x, size.z) < 1.6` | `_analyse` |
| WIDE_GAP_WARN | Pairwise, informational: `gap > 6.5` within `PAIR_SCAN 10.0`, no assist. Cross-branch pairs are expected noise. | `_analyse` |
| Platform detection | Every `CollisionShape3D` under the single `StaticBody3D` + first shape of each `Mover`/`CrumbleTile`/`Bridge`; world AABB via 8-corner transform (rotation handled) | `_collect_platforms`, `_world_aabb` |
| Assists | `Cannon`, `Portal`, `BoostPad`, `BouncePad`, `Conveyor`, `Mover`, `CrumbleTile`, `Bridge`, `FloorButton`, `Fan`, `CurrentJet`, `Turntable`, plus any tilted `BoxShape3D` (ramps) | `_collect_assists` |
| Start/finish | `_platform_under`: XZ containment preferred, else nearest top within 5 units | `_platform_under` |

Generator conventions (not probe rules — keep them anyway, they are what
players experience): gaps ≤ 4.0 (tier 0 ≤ 3.0), steps ≤ 1.0, widths ≥ 2.0
(`beam` default 2.0), `run(3, 1)` lead-ins.

---

## 2. KEEP / MODIFY / CUT

| v1 proposal | Verdict | One-line justification |
|---|---|---|
| `arc` verb | **MODIFY** | Keep, but build from `b.box(..., yaw)` + `b.wall()` kerbs, append waypoints to `b.route` directly; probe sees inflated AABBs (see §3). |
| `spiral` verb | **MODIFY** | Keep as `arc` + rise per pad ≤ 1.0; stacked pads at same XZ need the TALL_STEP check in §3. |
| `switchback` | **KEEP** | Pure `turn`/`run` composition; zero probe risk. |
| `detour` | **MODIFY** | Keep as a 4-turn rectangle recipe, not a "loop that leaves the line" — with 4 headings it is a rectangle; say so. |
| `climb` | **MODIFY** | Drop the invented ≥ 0.25 ramp rule; enforce rise ≤ 1.0 per ramp/step segment (probe apex rule) and `length ≥ 2 × rise`. |
| `descent` | **KEEP** | Drops are probe-safe by definition; mirror of `climb` with landing pads. |
| `island_hop` | **MODIFY** | Must use discrete `b.floor()` pads, never `_slab()` (which connects); gap ≤ 4.0, pad ≥ 4.0. |
| `vista` | **CUT** | `arena(size, gems, guards=0)` already exists; add a `tip()` call instead of a new verb. |
| `overlook()` | **CUT** | Landmark bearing from the finish pad is enough; the anchor plumbing (builder var → `scenery()` → `Scenery.build`) costs more than it buys. |
| New recipes (8) | **MODIFY** | Keep 6 (`arc_run`, `spiral_climb`, `switchback_run`, `detour_loop`, `island_chain`, `climb_run`); `vista_stop` → `arena` recipe; `descent_run` folds into `climb_run`'s mirror. Total 36 → 42. |
| Novelty tracking | **MODIFY** | Keep, but pass a `chapter_state` dict into `build_level` (like `used_titles`); drop the "guarantees ≥ 2 per chapter" claim — with ~190 draws per chapter it is already near-certain. |
| Combination recipes (8) | **MODIFY** | Keep `ice_laser`, `mover_laser`, `mud_patrol`, `turntable_arena`; `belt_crumble` → add to gw/tr/av pools only; `fan_gap` needs a new composition (not `fan()`); `beam_wind` → condition in `build_level`, not a recipe; `cannon_glide` → set-pieces only (probe cannot model it). |
| Chapter-unique verbs (2/chapter) | **KEEP** | Thin wrappers over new verbs with chapter hints; Aurora already has 3. |
| Four acts per 12-block | **MODIFY** | Keep the act table, but Capstone must explicitly override `segment_count` (5–6) — see C8. |
| Set-pieces (levels 24/48) | **MODIFY** | Generate from `SETPIECES` templates in `gen_levels.py` (C7); hand-authoring is dropped. |
| Landmark system | **MODIFY** | Keep one hero landmark per biome, but place from the *finish* bearing relative to course centre and accept "visible from most of the course", not "always from the start pad". |
| Three scenery bands | **MODIFY** | Two bands already exist (C2); add only a far band (tall kinds, scale 1.6–2.2, `clear + 20` to `clear + 40`) and a `ground_y` reference. |
| Density tiers (`seed % 3`) | **KEEP** | Zero-cost count scaling ×0.7 / ×1.0 / ×1.3. |
| `tod` / `weather` | **MODIFY** | Keep the fields and multiplier tables, but apply via a new `Atmosphere.apply_mood()` called from `game.gd` (C5); weather does not touch motes. |
| Surface `seam`/`crack` | **MODIFY** | Keep the idea; add real shader code + `Biome` fields with 0.0 no-op defaults (C6). |
| Power-ups placed, not modulo | **KEEP** | Post-pass in `build_level` keyed on `names`; deterministic, no RNG stream change. |
| Gimmick-as-scenery decor | **MODIFY** | Build Scenery-side from `_put` unit meshes (C11); no builder `decor()`, no script nodes. |
| Builder-only verbs (`portal_pair`, `spinner`, `boost`, `water`) | **KEEP** | Thin Trail wrappers; `boost`/`portal` are probe assists, so they *help* BFS. |
| WP0–WP6 structure | **MODIFY** | Keep the order, fix WP1 exemplar location (C9), move builder-only verbs into WP1, and split WP5's regeneration into one commit. |

---

## 3. Probe safety for new Trail verbs (concrete)

The probe never reads Trail code. It builds the level through
`LevelBuilder`, collects every static `CollisionShape3D` plus the first
shape of each mover/crumble/bridge, and BFSes AABBs with `_jumpable`.
New verbs are safe iff the geometry they lay satisfies the rules below.
Waypoints (`b.route`) affect only the headless test bot, never the probe.

1. **Rotated pads are AABB-inflated, which helps BFS.** A 6×6 pad at 45°
   measures as an 8.49×8.49 AABB (`_world_aabb` corner transform). Adjacent
   arc pads therefore overlap in AABB space even when they only touch in
   reality, so `_jumpable` sees `gap = 0`. Overlap ≥ 50% of pad width
   between consecutive pad centres is still required — not for the probe,
   but so the marble physically stays on the course.
2. **Never use `_slab()` for discrete pads.** `_slab` lays one continuous
   floor and moves the cursor; `island_hop` and `arc` must call
   `b.box()` / `b.floor()` per pad and set `at` themselves. `_slab`'s
   `_thickness` bookkeeping must not leak into arc pads (set thickness
   explicitly, 1.0).
3. **Kerbs via `b.wall()`, not `_kerb()`.** `_kerb` assumes the integer
   `heading`. Arc pads kerb their two outer edges with `b.wall(from, to,
   0.8)` — `wall()` already rotates by `atan2(run.x, run.z)`. Kerb
   thickness 0.4 / height 0.8 keeps them below the probe's 0.9 thickness
   filter, so they are never mistaken for platforms.
4. **Rise per pad ≤ 1.0.** `_jumpable` rejects `step > apex` (≈ 1.4 at
   g=1.0, less at high gravity) unless an assist sits within 5.0 of the
   gap midpoint. Spiral pads are separate platforms, so rise ≤ 1.0 per
   pad keeps every BFS edge legal without assists. Stacked spiral pads at
   the same XZ also stay under the pairwise `TALL_STEP` limit
   (`apex * 0.96` ≈ 1.34).
5. **Ramps are assists, not slopes.** The probe does not model ramp
   slopes; a tilted box near a gap midpoint counts as an assist. `climb`
   therefore alternates `ramp()` (rise ≤ 1.0, `length ≥ 2 × rise`) and
   `step()` (≤ 1.0). Do not claim a slope-ratio rule — there is none.
6. **No floating platforms.** Every pad's top must be reachable from the
   previous pad by rule 4 or by a gap ≤ 4.0 (generator convention; probe
   reach is ~9.0 at g=1.0, so 4.0 is conservative). `island_hop` pads
   are ≥ 4.0 wide (NARROW limit is 1.6, thickness ≥ 0.9).
7. **Waypoints go to `b.route` directly.** `way()`/`pt()` use the integer
   `heading`. Arc/spiral/island verbs append `"%.2f,%.2f,%s"` entries
   computed from the fractional heading, exactly as `arena()` does.
   Use the existing flag vocabulary (`s6`, `s7`, `j`, `h%.1f`) — the
   headless bot already understands them; no new route format.
8. **Start/finish platforms must exist.** `_platform_under` needs a top
   under `builder.start_position` and `builder.finish.position` (XZ
   containment preferred, else nearest top within 5 units). New verbs
   never move the start/finish pads; `finish()` stays the last call.
9. **Cross-branch WARN noise is expected.** Spiral/switchback courses
   produce pairwise `WIDE_GAP_WARN` flags between pads the player never
   jumps between. These are informational only; the gate is UNREACHABLE
   count vs the WP0 baseline, not WARN count.
10. **Assists help, never hurt.** `boost()`, `portal_pair()`, `spinner()`
    (no — spinner is not in `_collect_assists`; it is a hazard, keep it
    off the route centreline), `water()` (not an assist; place beside
    the route, never under it) — only `boost` and `portal` are BFS
    assists. `spinner` and `water` verbs must lay their own floor first
    and place the gimmick on it.

---

## 4. What v1 missed (high impact, cheap)

- **Per-chapter music already exists — extend it, don't build it.**
  `autoload/music.gd:track_for_level` maps biome/dark/wind to 6 tracks;
  only the last 2 levels of the whole tour get `finale_theme`. Cheap win:
  level 48 of each chapter (index 47) also gets `finale_theme`. One
  condition in `track_for_level`; `tools/w5_count.gd` still passes
  (finale is a known track).
- **Camera/feel is pinned by tests — do not touch blindly.**
  `test_difficulty_tuning.py` pins `follow_rate ≥ 2.0`, `follow_cone ≥
  125°`, `MAX_FOLLOW_YAW_RATE`, marble `max_speed ≤ 12.0`, coyote/buffer
  times. Any feel change must update the test in the same commit and
  re-run the probe. v2 proposes **no** camera changes; the only feel
  item is gem guidance (below), which is geometry, not physics.
- **Gems as guidance.** Gems already sit on the route, but arc/spiral
  pads get a gem on the *outer* edge of each pad (the line the player
  should take), and `island_hop` gets one gem per pad centre. This
  teaches the curve without a tip. Cost: zero new systems.
- **Checkpoint drama.** `checkpoint()` exists and is placed by tier.
  Add: a `tip()` at every checkpoint ("Checkpoint — breathe") and, in
  Capstone act, a power-up placed *before* the checkpoint segment
  (post-pass, §2). No new nodes.
- **Level-select presentation.** `LevelCatalog` already has 25
  `PAGE_TITLES` (5 hand + 5 chapters × 4 pages). Cheap win: show
  `tod`/`weather` tags on the level card via `LevelDef.conditions()`
  (add `DAWN`/`DUSK`/`NIGHT`/`MIST`/`ASH` tags when non-default). No
  layout change.
- **Start/finish dressing.** `finish()` is rails-off and bare. Add a
  gem arc on the finish pad (gems have no collision — probe-invisible)
  and keep `start()` as is. One-line change in `finish()`, visible in
  every level.
- **Trail surface variety.** `_slab` already accepts a `surface`
  parameter; `run()` does not expose it. Add `run(..., surface =
  LevelBuilder.Surface.FLOOR)` and let `arc`/`spiral` accept a surface
  too (ice arcs for Glassworks, etc.). Additive, no shader work.
- **Secrets/tips already exist** (34% secrets, 4 kinds, 648 tips) —
  v1's D6 understated this. The pacing gap is acts, not absence; do not
  re-propose secret systems.

---

## 5. Work packages

Order matters: verbs first, scenery second (probe-invisible), generator
last (regeneration is the risky step). Each WP lists exact files, exact
new functions/fields, an acceptance test, and a rollback note.

### WP0 — Baseline capture (0.5 day, no code)

- Run `godot --headless --path . res://tools/difficulty_probe.tscn`
  over all 300 levels; record UNREACHABLE count + level ids, plus
  WIDE_GAP_WARN / TALL_STEP / NARROW counts for reference.
- Run `tools/headless_test.gd` and `tools/w1_polish_test.gd`; record
  pass lists. Run `python tools/test_difficulty_tuning.py` (expect
  30/30) and `python tools/gen_levels.py --dry-run` (expect VERIFY
  green, as verified 2026-12-25).
- **Gate**: baseline files committed under `docs/design/baseline_v2/`.
  Every later WP diffs against this. **Rollback**: n/a (no code).

### WP1 — Trail verbs (2–3 days)

- Files: `levels/trail.gd` only (plus `tools/test_defs/` exemplars and
  a `tools/trail_verbs_test.gd` scene — **not** `levels/defs/`, see C9).
- New functions (all additive, all using `b.box`/`b.floor`/`b.wall`
  directly, never `_slab` for discrete pads):
  - `arc(radius: float, sweep_deg: float, gems: int = 0, surface =
    LevelBuilder.Surface.FLOOR)` — pads of `width × width` stepped
    along the arc, centre spacing ≤ `width / 2`, yaw = tangent angle,
    kerbs on outer edges via `b.wall(..., 0.8)`, waypoints appended to
    `b.route` with `s6`. Private helpers: `_heading_f: float` (degrees,
    new-verb only), `_pt_f(ahead, side, up)` using `Vector3` trig.
  - `spiral(radius: float, turns: float, rise_per_turn: float)` —
    `arc` repeated, rise per pad ≤ 1.0 enforced with `push_error` +
    clamp (never silently exceed).
  - `climb(total_rise: float, length: float)` — alternating `ramp()`
    (rise ≤ 1.0, `length ≥ 2 × rise`) and `step()` (≤ 1.0), kerbed.
  - `descent(total_fall: float, length: float)` — `drop()` + landing
    pads.
  - `island_hop(count: int, gap: float = 3.0, pad: float = 4.0)` —
    discrete `b.floor()` pads, one gem per pad, gap ≤ 4.0 enforced.
  - `switchback(length: float, legs: int = 2)` — `turn`/`run` only.
  - `detour(length: float, gems: int = 3)` — 4-turn rectangle.
  - `portal_pair()`, `spinner()`, `boost()`, `water()` — thin wrappers
    over `b.portal_pair` / `b.spinner` / `b.boost_pad` / `b.water`,
    laying floor first, waypoints via `_visit`/`way`.
  - `run(..., surface = LevelBuilder.Surface.FLOOR)` — new optional
    parameter only.
- No def changes. Three exemplar defs in `tools/test_defs/` using
  `arc`/`spiral`/`climb`.
- **Gate**: `trail_verbs_test.gd` builds all exemplars; probe on
  exemplars reports no UNREACHABLE; probe sweep over all 300 existing
  defs identical to WP0 baseline; `test_difficulty_tuning.py` 30/30.
- **Rollback**: revert `levels/trail.gd` + delete `tools/test_defs/`.
  No def was touched, so nothing else can break.

### WP2 — Scenery: landmark, far band, ground reference (2 days)

- Files: `world/scenery.gd`, `levels/level_builder.gd`,
  `tools/w1_polish_test.gd`.
- `Scenery.build(parent, biome, seed, span, center, finish_pos:
  Vector3 = Vector3.INF, ground_y: float = 0.0)` — new optional params
  (existing callers unaffected). `LevelBuilder.scenery()` passes
  `finish.position` (guarded: only if `finish != null`) and
  `ground_y = finish.position.y` (deck reference; **not**
  `bounds.position.y`, which includes secret ledges up to 3.5 below
  deck).
- `LANDMARKS` table keyed by `Biome.SceneryStyle`: one builder per
  style reusing `_put`/`_tree`/`_arch` primitives, scale 2.5–4.0×.
  Placement: bearing from course centre toward `finish_pos`, distance
  `clear + 14` along that bearing. Exactly one per level.
- Far band: tall kinds only, scale 1.6–2.2, `clear + 20` to
  `clear + 40`. Near/mid bands unchanged (they already exist, C2).
  Non-floating props sit at `ground_y`; floating kinds keep air
  placement.
- Density tier: `seed % 3` → count scale ×0.7 / ×1.0 / ×1.3, applied
  on top of `structure_amount`.
- `scenery_stats()` gains `"landmark": String` (style key) and
  `"decor": int` (0 until WP6).
- **Gate**: probe sweep identical to WP0 (scenery is collision-free by
  construction — this gate proves it); `w1_polish_test.gd` asserts one
  landmark per biome; visual spot check on one level per chapter
  biome.
- **Rollback**: revert `scenery.gd` + `level_builder.gd` scenery
  call; `Scenery.build` signature is backward compatible (defaults).

### WP3 — Atmosphere: tod + weather (1 day)

- Files: `levels/level_def.gd`, `world/atmosphere.gd`,
  `game/game.gd`, `tools/gen_levels.py` (assignment only — no
  regeneration in this WP; hand-written defs may opt in).
- `LevelDef`: `var tod: int = 0` (0 NOON, 1 DAWN, 2 DUSK, 3 NIGHT),
  `var weather: int = 0` (0 CLEAR, 1 MIST, 2 ASH/SPRAY). Defaults
  preserve current rendering. `conditions()` gains `DAWN`/`DUSK`/
  `NIGHT`/`MIST`/`ASH` tags.
- New `Atmosphere.apply_mood(environment, sun, tod, weather)` — called
  from `game.gd` immediately after `_level.biome.apply(...)`. It only
  re-angles the existing `DirectionalLight3D` and scales
  `fog_density`/`fog_depth_begin`/`tonemap_exposure`/`sun_energy` by
  the multiplier tables (DUSK: elevation −25°, energy ×0.7, exposure
  ×0.9; NIGHT: elevation −10°, energy ×0.25, exposure ×0.8; MIST:
  fog ×1.6, fog_near ×0.7; ASH: fog ×1.2, exposure ×0.95). No new
  lights. Weather does **not** touch motes (C5).
- **Gate**: a level with `tod = 0, weather = 0` renders identically
  (screenshot diff vs WP0); `headless_test.gd` passes; `dark = true`
  behaviour unchanged (marble light logic untouched).
- **Rollback**: revert the three files; defaults make every existing
  def render as before.

### WP4 — Surface variety (1 day, not 0.5 — shader work, C6)

- Files: `world/surface.gdshader`, `levels/level_builder.gd`,
  `world/biome.gd`, 5 chapter `.tres` files
  (`glasshouse`, `jungle`, `ember`, `tidal`, `aurora`).
- Shader: add `uniform float seam_amount = 0.0` (grout-line emphasis
  on the checker cell border) and `uniform float crack_amount = 0.0`
  (dark crack lines from a hash of cell coordinates). Both are no-ops
  at 0.0 — existing levels render identically.
- `Biome`: `@export_range(0.0, 1.0) var seam_amount: float = 0.0`,
  `@export_range(0.0, 1.0) var crack_amount: float = 0.0`.
- `_surface_material(..., seam: float = 0.0, crack: float = 0.0)` —
  new optional params; callers pass `biome.seam_amount` /
  `biome.crack_amount`. Set values only in the 5 chapter `.tres`
  files (glasshouse seam high, ember crack high, meadow 0).
- **Gate**: non-chapter biomes render identically; chapter biomes
  visibly distinct in a screenshot pair; `w1_polish_test.gd` passes.
- **Rollback**: revert shader + biome + `.tres` edits; defaults are
  no-ops.

### WP5 — Generator: recipes, acts, novelty, set-pieces (3–4 days)

- Files: `tools/gen_levels.py` only. Regenerate all 240 defs in one
  commit, with the WP0 baseline diff attached.
- New `rec_*` (same `(lines, length, wait, hint)` contract, all
  respecting generator conventions): `arc_run`, `spiral_climb`,
  `switchback_run`, `detour_loop`, `island_chain`, `climb_run`,
  `descent_run`, `arena_stop` (uses `arena(..., guards=0)` + `tip`),
  plus combination recipes `ice_laser`, `mover_laser`, `mud_patrol`,
  `turntable_arena`, `portal_run`, `boost_run`. `belt_crumble` added
  to gw/tr/av pools. `fan_gap` and `cannon_glide` are **not** recipes
  (see C10) — `cannon_glide` appears only in set-pieces.
- Acts: `act_of(index)` — Teach (1st), Chain (2nd–3rd), Twist
  (4th–6th), Capstone (7th–12th). Capstone overrides
  `segment_count` to 5–6 (C8); Teach forces exactly one new verb and
  a guaranteed secret; Twist may add a condition (wind/gravity/dark
  via the existing condition block); Capstone gets a checkpoint and
  the `+2.0` gold bonus.
- Novelty: `build_level(..., chapter_state: dict)` — `chapter_state`
  tracks `used_verbs` per chapter (passed from `main()`, like
  `used_titles`). Sampling stays `rng.sample` (no `rng.choices`
  stream change); novelty only *reorders* eligibility: verbs below
  the chapter mean are preferred when the pool allows. Determinism
  preserved (same seed → same output).
- Power-ups: post-pass over `names` — SHIELD before arena/patrol,
  GRIP before ice/beam, FLARE before dark segments, MAGNET before
  gem rings; replaces the modulo extras. Teach act gets none.
- `SETPIECES` dict keyed by prefix, used for index 23 and 47 only
  (levels 24/48): hand-written *templates* in `gen_levels.py`
  (Prism Spiral, Canopy Drop, Forge Run, Low Tide Islands, Veil
  Spiral), built from WP1 verbs + existing gimmicks. Catalog
  arithmetic untouched.
- `tod`/`weather` assignment by act: Teach NOON/CLEAR, Twist DUSK or
  MIST, Capstone chapter-flavoured (Aurora NIGHT, Ember ASH).
- **Gate**: `gen_levels.py --dry-run` VERIFY all green (0 repeats,
  av-unique present, secrets/tips present, 240 distinct titles);
  probe sweep UNREACHABLE count ≤ WP0 baseline; `headless_test.gd`
  full pass; `test_difficulty_tuning.py` 30/30.
- **Rollback**: `git checkout -- levels/defs/` restores all 240 defs;
  the generator change is a single commit.

### WP6 — Gimmick-as-scenery decor (1–2 days)

- Files: `world/scenery.gd`, `tools/w1_polish_test.gd` only.
- Scenery-side `_decor(kind, at, yaw)` using existing `_put` unit
  meshes (fan blades, cannon barrel, bridge segments, portal ring) —
  mesh-only, no `CollisionObject3D`, no `Area3D`, no script (C11).
  2–4 dormant props per level in the near band, chosen from the
  level's own recipe names when available (broken bridge beside a
  `bridge_race` level, idle fan beside a `fan_lift` level).
- `scenery_stats()` reports `"decor"` count.
- **Gate**: probe sweep identical to WP5 result; `scenery_stats`
  decor count > 0 on sampled levels; `w1_polish_test.gd` passes.
- **Rollback**: revert `scenery.gd`; decor is purely additive.

Total: ~10–12 working days, one engineer. WP1–WP4 are independently
shippable; WP5 is the big visible win; WP6 is polish.

---

## 6. First 3 days — quick wins the owner can see fast

1. **Day 1 — Baseline + finish dressing.** Run WP0 (probe + tests,
   record baseline). Add the gem arc to `Trail.finish()` (probe-
   invisible, visible in every level). Gate: probe sweep identical.
2. **Day 1–2 — Scenery far band + density tiers.** WP2 minus the
   landmark table: far band + `seed % 3` density. Gate: probe sweep
   identical, `w1_polish_test.gd` passes. Visible skyline variety
   with zero risk.
3. **Day 2 — Capstone music.** Level 48 of each chapter →
   `finale_theme` in `track_for_level`. Gate: `w5_count.gd` passes.
4. **Day 2–3 — `arc` verb + exemplar.** WP1's `arc` only, exemplar
   in `tools/test_defs/`. Gate: probe on exemplar, no UNREACHABLE.
5. **Day 3 — tod/weather assignment only.** WP3's fields +
   `apply_mood`, generator assigns tod/weather by act but **no**
   regeneration yet (hand-written defs opt in). Gate: screenshot
   diff for defaults, `headless_test.gd` passes.

After day 3 the owner sees: dressed finish pads, varied skylines,
capstone fanfares, a curved course, and mood variation — before any
of the 240 defs are regenerated.

---

## 7. Risk register (revised)

| Risk | Mitigation |
|---|---|
| `arc`/`spiral` AABB inflation hides a real gap | Overlap ≥ 50% of pad width (physical, not probe) + WP1 exemplar probe gate. |
| Spiral stacked pads trigger TALL_STEP | Rise per pad ≤ 1.0 < `apex * 0.96` (≈ 1.34 at g=1.0); WP1 gate checks exemplar flags. |
| Regeneration changes gold/silver players already beat | Same formula + capstone `+2.0` only; save keys are level ids, unchanged. |
| Landmark occludes the course | Distance `clear + 14` along the finish bearing from course centre; WP2 visual gate per biome. |
| tod/weather makes a level unreadable | Conservative multipliers (energy ≥ 0.25×, fog ≤ 1.6×); NIGHT only via `dark` or Aurora capstones. |
| APK growth | Zero new textures; decor reuses shared unit meshes. Verify at export (target < 50 KB, unmeasured). |
| Novelty tracking reshuffles all levels | Accepted — WP5 is a full regeneration; determinism (same seed → same output) is preserved, which is what the tests check. |
| `cannon_glide` / `fan_gap` false UNREACHABLE | `cannon_glide` set-pieces only, documented as known probe false positives; `fan_gap` not a recipe. |

---

## 8. What v2 deliberately does not do

- No new gimmick physics, power-up kinds, or enemy AI. The 26
  gimmick scripts are enough; the problem was usage, not inventory.
- No new biomes. 15 is plenty; the fix is variation *within* the 5
  chapter biomes (tod/weather/density).
- No hand-authoring all 240 levels. The generator stays the engine;
  hand authorship is reserved for the 10 set-piece templates.
- No VFX rework. `fx/` and `effects/` are done.
- No camera/physics changes. `test_difficulty_tuning.py` pins them;
  feel work needs its own review.
- No changes to `LevelCatalog` ordering, page titles, or save format.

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
| Atmosphere application | `world/atmosphere.gd`, `game/game.gd` |
| Surface shader | `world/surface.gdshader` |
| Music selection | `autoload/music.gd` |
| Probe (do not weaken) | `tools/difficulty_probe.gd` |
| Headless / polish tests | `tools/headless_test.gd`, `tools/w1_polish_test.gd` |
| Tuning tests | `tools/test_difficulty_tuning.py` |
