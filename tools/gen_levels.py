#!/usr/bin/env python3
"""Deterministic level generator for 005-marble (cykgames, 2026-12-13).

Composes Trail-based level defs into five new chapters (48 levels each,
240 new levels total). Every level is a sequence of validated segment
recipes built from Trail primitives whose geometry stays inside the
difficulty probe's jump budget:

  - gaps <= 4.0 (flat reach ~8.1 with REACH_MARGIN 0.9)
  - steps <= 0.8 (apex ~1.4)
  - walkable tops >= 2.0 wide (NARROW limit 1.6)
  - movers/bridges/fans/bounce pads/belts count as probe assists

Run:  python tools/gen_levels.py [--out levels/defs] [--dry-run]
Deterministic: fixed seeds per chapter, no wall-clock or dict-order input.

NOTE (W1x 2026-12-13): the per-level `##` docstring embeds the chapter
total (LEVELS_PER_CHAPTER). Regenerating after changing that constant
rewrites the docstring line of every pre-existing def (comment-only, no
gameplay change). The original 180 defs (indices 1-36) were kept
byte-identical by restoring them via git checkout after the 36->48
expansion; only levels 37-48 are new output.
"""
from __future__ import annotations

import argparse
import random
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
DEFS_DIR = REPO / "levels" / "defs"

# --- Chapter definitions -----------------------------------------------------

CHAPTERS = [
    {
        "prefix": "gw", "name": "Glassworks", "biome": "glasshouse",
        "adjectives": ["Frost", "Mirror", "Shard", "Crystal", "Vapor", "Prism"],
        "nouns": ["Lane", "Hall", "Crossing", "Steps", "Ferry", "Gallery"],
        "flavors": ["Glass underfoot, nothing wasted.",
                    "Every pane remembers a footprint.",
                    "Shard and shimmer, mind the seams."],
        "pool": ["ice_lane", "ice_turn", "beam_narrow", "crumble_cross",
                 "bumper_alley", "ferry", "bridge_build", "fan_lift",
                 "laser_field", "bounce_up", "ramp_climb", "gap_hop",
                 "step_climb", "turn_loop", "slalom", "zigzag",
                 "bounce_gap", "fan_bridge", "turntable"],
    },
    {
        "prefix": "vd", "name": "Verdant Deep", "biome": "jungle",
        "adjectives": ["Mossy", "Thorn", "Vine", "Fern", "Root", "Canopy"],
        "nouns": ["Hollow", "Path", "Clear", "Stair", "Bridge", "Grove"],
        "flavors": ["The undergrowth fights back.",
                    "Green closes in behind you.",
                    "Root and vine, do not stumble."],
        "pool": ["mud_pit", "belt_ride", "bounce_up", "arena", "patrol_run",
                 "sentry_run", "key_gate", "crumble_cross", "gap_hop",
                 "step_climb", "drop_run", "ferry", "slalom", "zigzag",
                 "turn_loop", "run", "belt_crumble", "bounce_gap", "jet_run"],
    },
    {
        "prefix": "ef", "name": "Ember Foundry", "biome": "ember",
        "adjectives": ["Cinder", "Slag", "Forge", "Bellows", "Iron", "Coal"],
        "nouns": ["Race", "Works", "Crossing", "Chute", "Yard", "Press"],
        "flavors": ["The line never stops. Neither do you.",
                    "Heat and hurry, keep rolling.",
                    "Slag underfoot, the forge waits."],
        "pool": ["belt_fight", "laser_field", "slalom", "crumble_cross",
                 "ferry", "bridge_race", "sentry_run", "bumper_alley",
                 "gap_hop", "zigzag", "turn_loop", "run", "step_climb",
                 "beam_narrow", "belt_crumble"],
    },
    {
        "prefix": "tr", "name": "Tidal Reef", "biome": "tidal",
        "adjectives": ["Tide", "Coral", "Kelp", "Spray", "Harbor", "Pearl"],
        "nouns": ["Reach", "Ferry", "Ledge", "Drift", "Cove", "Run"],
        "flavors": ["Low water, long jumps.",
                    "Salt spray and slick stone.",
                    "The reef wakes with the tide."],
        "pool": ["ferry", "ferry_pair", "gap_hop", "drop_run", "fan_lift",
                 "bounce_up", "belt_ride", "ice_lane", "zigzag", "turn_loop",
                 "run", "step_climb", "bridge_build", "mud_pit",
                 "reef_cannon", "bounce_gap", "fan_bridge", "jet_run"],
    },
    {
        "prefix": "av", "name": "Aurora Veil", "biome": "aurora",
        "adjectives": ["Aurora", "Polar", "Comet", "Nimbus", "Star", "Veil"],
        "nouns": ["Watch", "Crossing", "Drift", "Span", "Orbit", "Trail"],
        "flavors": ["Dark, bright, and slightly sideways.",
                    "The veil hides the way down.",
                    "Northern lights, unreliable footing."],
        # laser_mover / dark_crumbles / veil_glide exist in NO other chapter
        # pool: Aurora Veil teaches mechanics the other four never show.
        "pool": ["bridge_race", "laser_field", "beam_narrow", "crumble_cross",
                 "ferry", "patrol_run", "sentry_run", "zigzag", "gap_hop",
                 "turn_loop", "run", "step_climb", "bounce_up", "fan_lift",
                 "laser_mover", "dark_crumbles", "veil_glide", "turntable"],
    },
]

LEVELS_PER_CHAPTER = 48

# Per-chapter starting tier offset (P-B1 difficulty smoothing). The old curve
# reset every chapter to tier 0, so the hardest Tidal Reef tier was followed by
# Glassworks_01 back at tier 0 -- a sawtooth. Offsetting later chapters up one
# step keeps the overall ramp monotone-ish across all 300 while every chapter
# still ramps 0->1->2 internally (except the Aurora Veil finale, which starts
# at the top). Tier 2 stays inside the same guardrails (gaps<=4, steps<=1), so
# this is harder, never impossible.
CHAPTER_BASE_TIER = [0, 1, 1, 1, 2]

# --- Segment recipes ----------------------------------------------------------
# Each recipe returns (lines, length, wait, hint). Lines are Trail calls.

def _f(x: float) -> str:
    return str(int(x)) if float(x).is_integer() else f"{x:.1f}"


def rec_run(rng, tier):
    length = rng.choice([8.0, 10.0, 12.0])
    gems = rng.randint(1, 3)
    return [f"t.run({_f(length)}, {gems})"], length, 0.0, "a clean roll"


def rec_gap_hop(rng, tier):
    gap = [2.5, 3.0, 3.5, 4.0][min(tier, 3)]
    if tier == 0:
        gap = min(gap, 3.0)
    return [f"t.run(4, 1)", f"t.gap({_f(gap)})", "t.run(5, 1)"], 9.0 + gap, 0.0, \
        "mind the gaps"


def rec_step_climb(rng, tier):
    rise = 0.8 if tier < 2 else 1.0
    return [f"t.run(4, 1)", f"t.step({_f(rise)})", "t.run(4, 1)",
            f"t.step({_f(rise)})", "t.run(4, 1)"], 12.0, 0.0, "climb as you go"


def rec_drop_run(rng, tier):
    fall = [1.2, 1.5, 2.0][min(tier, 2)]
    return [f"t.run(4, 1)", f"t.drop({_f(fall)})", "t.run(4, 1)",
            f"t.drop({_f(fall)})", "t.run(4, 1)"], 12.0, 0.0, "roll off the edges"


def rec_ice_lane(rng, tier):
    length = rng.choice([10.0, 12.0, 14.0])
    gems = rng.randint(1, 3)
    return [f"t.ice({_f(length)}, {gems})"], length, 0.0, "ice keeps your speed"


def rec_ice_turn(rng, tier):
    direction = "Trail.LEFT" if rng.random() < 0.5 else "Trail.RIGHT"
    return [f"t.ice(8, 1)", f"t.turn({direction})", "t.ice(8, 1)"], 16.0, 0.0, \
        "brake before the corner"


def rec_crumble_cross(rng, tier):
    count = [3, 4, 5][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.crumbles({count})", "t.run(4, 1)"], 7.0 + count * 3.0, \
        1.0, "the tiles will not hold"


def rec_belt_ride(rng, tier):
    length = rng.choice([10.0, 12.0])
    speed = [4.0, 5.0, 6.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.belt({_f(length)}, false, {_f(speed)})",
            "t.run(4, 1)"], 7.0 + length, 0.0, "the belt carries you"


def rec_belt_fight(rng, tier):
    length = rng.choice([10.0, 12.0])
    speed = [4.0, 5.0, 6.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.belt({_f(length)}, true, {_f(speed)})",
            "t.run(4, 1)"], 7.0 + length, 3.0, "roll back against the belt"


def rec_ferry(rng, tier):
    travel = [6.0, 8.0, 10.0][min(tier, 2)]
    period = [8.0, 7.0, 6.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.mover({_f(travel)}, {_f(period)})",
            "t.run(5, 1)"], 8.0 + travel, 6.0, "the platform will not wait"


def rec_ferry_pair(rng, tier):
    travel = [5.0, 6.0, 8.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.mover({_f(travel)}, 7.0)", "t.run(4, 1)",
            f"t.mover({_f(travel)}, 7.0)", "t.run(5, 1)"], 12.0 + travel * 2, \
        12.0, "two ferries, no hurry"


def rec_bridge_build(rng, tier):
    length = rng.choice([10.0, 12.0, 14.0])
    return [f"t.run(3, 1)", f"t.bridge({_f(length)}, 0.0, 2)", "t.run(4, 1)"], \
        7.0 + length, 0.0, "the button builds the bridge"


def rec_bridge_race(rng, tier):
    length = rng.choice([10.0, 12.0])
    seconds = [6.0, 5.0, 4.5][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.bridge({_f(length)}, {_f(seconds)}, 2)",
            "t.run(4, 1)"], 7.0 + length, 5.0, "beat the bridge timer"


def rec_laser_field(rng, tier):
    count = [2, 3, 3][min(tier, 2)]
    spacing = [5.0, 4.5, 4.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.lasers({count}, {_f(spacing)})",
            "t.run(4, 1)"], 7.0 + spacing * (count + 1), 2.0, "wait for the dark"


def rec_bounce_up(rng, tier):
    rise = [2.0, 2.5, 3.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.bounce({_f(rise)})", "t.run(4, 1)"], 7.0, 0.0, \
        "the pad throws you up"


def rec_fan_lift(rng, tier):
    rise = [2.5, 3.0, 4.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.fan({_f(rise)})", "t.run(4, 1)"], 7.0, 0.0, \
        "ride the updraft"


def rec_ramp_climb(rng, tier):
    # Keep rise/length >= 0.25 so the probe counts the ramp as a gap assist
    # (its basis.y must tilt past the 0.985 dot threshold) and the ramp
    # centre stays within ASSIST_RADIUS of the step midpoint.
    length = 8.0
    rise = [2.0, 2.5, 3.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.ramp({_f(length)}, {_f(rise)})",
            "t.run(4, 1)"], 7.0 + length, 0.0, "take the slope"


def rec_bumper_alley(rng, tier):
    count = [3, 4, 5][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.bumpers({count})", "t.run(4, 1)"], \
        7.0 + count * 4.0, 0.0, "the bumpers scatter you"


def rec_slalom(rng, tier):
    count = [3, 4, 5][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.slalom({count})", "t.run(4, 1)"], \
        7.0 + count * 5.0, 0.0, "weave between the blocks"


def rec_mud_pit(rng, tier):
    length = rng.choice([6.0, 8.0, 10.0])
    return [f"t.run(3, 1)", f"t.mud({_f(length)})", "t.run(4, 1)"], \
        7.0 + length, 2.0, "the tar slows you down"


def rec_arena(rng, tier):
    guards = [0, 1, 2][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.arena(14.0, 6, {guards})", "t.run(4, 1)"], \
        7.0 + 14.0, 4.0, "clear the ring"


def rec_patrol_run(rng, tier):
    period = [3.6, 3.2, 2.8][min(tier, 2)]
    return [f"t.run(4, 1)", f"t.patrol(3.0, {_f(period)})", "t.run(4, 1)"], \
        8.0, 0.0, "dodge the patrol"


def rec_sentry_run(rng, tier):
    reach = [10.0, 12.0, 12.0][min(tier, 2)]
    return [f"t.run(4, 1)", f"t.sentry(0.0, 3.0, {_f(reach)})", "t.run(4, 1)"], \
        8.0, 0.0, "the sentry shoots on a timer"


def rec_key_gate(rng, tier):
    return [f"t.run(4, 1)", "t.key()", "t.gate()", "t.run(4, 1)"], 8.0, 0.0, \
        "the key opens the gate"


def rec_beam_narrow(rng, tier):
    length = rng.choice([10.0, 12.0, 14.0])
    gems = rng.randint(1, 2)
    return [f"t.run(3, 1)", f"t.beam({_f(length)}, {gems})", "t.run(3, 1)"], \
        6.0 + length, 0.0, "stay on the beam"


def rec_turn_loop(rng, tier):
    direction = "Trail.LEFT" if rng.random() < 0.5 else "Trail.RIGHT"
    return [f"t.run(4, 1)", f"t.turn({direction})", "t.run(4, 1)",
            f"t.turn({direction})", "t.run(4, 1)"], 12.0, 0.0, "follow the turns"


def rec_zigzag(rng, tier):
    gap = [2.0, 2.5, 3.0][min(tier, 2)]
    direction = "Trail.LEFT" if rng.random() < 0.5 else "Trail.RIGHT"
    return [f"t.run(4, 1)", f"t.gap({_f(gap)})", "t.run(3, 1)",
            f"t.turn({direction})", "t.run(4, 1)", f"t.gap({_f(gap)})",
            "t.run(4, 1)"], 15.0 + gap * 2, 0.0, "zigzag onward"


def rec_laser_mover(rng, tier):
    # Aurora-Veil-ONLY combination: ride the ferry across the void, then thread
    # the laser field on the far side. Chains mover + lasers (two verbs).
    travel = [6.0, 7.0, 8.0][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.mover({_f(travel)}, 7.0)",
            "t.lasers(2, 4.5)", "t.run(4, 1)"], \
        7.0 + travel + 13.5, 8.0, "the lasers wait for no platform"


def rec_dark_crumbles(rng, tier):
    # Aurora-Veil-ONLY: crumble tiles that read as shadows until you are on
    # them. The dark chapter condition is what makes this one unique.
    count = [4, 5, 6][min(tier, 2)]
    return [f"t.run(3, 1)", "t.tip(\"Tiles you can only see in the dark\")",
            f"t.crumbles({count}, false)", "t.run(4, 1)"], \
        7.0 + count * 3.0, 1.0, "the dark hides the tiles"


def rec_veil_glide(rng, tier):
    # Aurora-Veil-ONLY setpiece: a glide under the veil wind. Distance stays
    # inside the flat jump budget so the probe never sees a PLANE false
    # positive; the glide is flavour, the gap is jumpable on its own.
    fall = [1.5, 2.0, 2.5][min(tier, 2)]
    return [f"t.run(4, 1)", "t.tip(\"The veil carries gliders\")",
            f"t.glide(6.0, {_f(fall)})", "t.run(8, 2)"], \
        4.0 + 6.0 + 8.0, 0.0, "glide the long way down"


def rec_reef_cannon(rng, tier):
    # Tidal-Reef-ONLY setpiece: a cannon that hurls you across the reef. The
    # cannon is a probe assist and the platform gap stays inside the jump
    # budget, so this never trips UNREACHABLE.
    dist = [8.0, 9.0, 10.0][min(tier, 2)]
    return [f"t.run(4, 1)", "t.tip(\"The cannon throws you far\")",
            f"t.cannon({_f(dist)}, 0.0)", "t.run(16, 2)"], \
        4.0 + dist + 16.0, 0.0, "aim for the far ledge"


def rec_belt_crumble(rng, tier):
    # Combination: a forward belt feeds you straight into a crumble crossing.
    length = rng.choice([8.0, 10.0])
    speed = [4.0, 5.0, 6.0][min(tier, 2)]
    count = [3, 4, 4][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.belt({_f(length)}, false, {_f(speed)})",
            f"t.crumbles({count})", "t.run(4, 1)"], \
        7.0 + length + count * 3.0, 1.0, "the belt feeds the crumble"


def rec_bounce_gap(rng, tier):
    # Combination: a bounce pad launches you up and over a gap onto a ledge.
    rise = [2.0, 2.5, 3.0][min(tier, 2)]
    gap = [2.5, 3.0, 3.5][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.bounce({_f(rise)})", f"t.gap({_f(gap)})",
            "t.run(5, 1)"], 7.0 + gap, 0.0, "bounce up, jump the gap"


def rec_fan_bridge(rng, tier):
    # Combination: ride the updraft to a bridge button, then race the timer.
    rise = [2.5, 3.0, 3.5][min(tier, 2)]
    length = rng.choice([10.0, 12.0])
    seconds = [6.0, 5.0, 4.5][min(tier, 2)]
    return [f"t.run(3, 1)", f"t.fan({_f(rise)})",
            f"t.bridge({_f(length)}, {_f(seconds)}, 2)", "t.run(4, 1)"], \
        7.0 + length, 5.0, "fan up, bridge across"


# --- The two gimmicks that arrived after the chapters were first cut ---------
#
# A turntable and a jet are both aids. The disc turns under a marble that is
# already standing on solid floor, and the current pushes the way the course is
# already going. Neither can drop the marble, neither asks for a timed input, and
# the difficulty probe counts both as assists, so they widen what a level looks
# like without moving its difficulty at all.

def rec_turntable(rng, tier):
    radius = [2.4, 2.6, 2.8][min(tier, 2)]
    rate = [0.7, 0.9, 1.15][min(tier, 2)]
    return ["t.run(3, 1)", f"t.turntable({_f(radius)}, {_f(rate)})",
            "t.run(4, 1)"], 9.0 + radius * 2.0, 0.0, \
        "the floor turns under you"


def rec_jet_run(rng, tier):
    length = rng.choice([10.0, 12.0, 14.0])
    speed = [7.0, 8.5, 10.0][min(tier, 2)]
    return ["t.run(3, 1)", f"t.jet({_f(length)}, {_f(speed)})",
            "t.run(4, 1)"], 7.0 + length, 0.0, \
        "the current pushes you along"


RECIPES = {
    "run": rec_run, "gap_hop": rec_gap_hop, "step_climb": rec_step_climb,
    "drop_run": rec_drop_run, "ice_lane": rec_ice_lane, "ice_turn": rec_ice_turn,
    "crumble_cross": rec_crumble_cross, "belt_ride": rec_belt_ride,
    "belt_fight": rec_belt_fight, "ferry": rec_ferry, "ferry_pair": rec_ferry_pair,
    "bridge_build": rec_bridge_build, "bridge_race": rec_bridge_race,
    "laser_field": rec_laser_field, "bounce_up": rec_bounce_up,
    "fan_lift": rec_fan_lift, "ramp_climb": rec_ramp_climb,
    "bumper_alley": rec_bumper_alley, "slalom": rec_slalom, "mud_pit": rec_mud_pit,
    "arena": rec_arena, "patrol_run": rec_patrol_run, "sentry_run": rec_sentry_run,
    "key_gate": rec_key_gate, "beam_narrow": rec_beam_narrow,
    "turn_loop": rec_turn_loop, "zigzag": rec_zigzag,
    "laser_mover": rec_laser_mover, "dark_crumbles": rec_dark_crumbles,
    "veil_glide": rec_veil_glide, "reef_cannon": rec_reef_cannon,
    "belt_crumble": rec_belt_crumble, "bounce_gap": rec_bounce_gap,
    "fan_bridge": rec_fan_bridge, "turntable": rec_turntable,
    "jet_run": rec_jet_run,
}

# --- Level assembly -----------------------------------------------------------

AILMENTS = ["PowerUps.Kind.SLOW", "PowerUps.Kind.DIZZY", "PowerUps.Kind.HEAVY"]

# Recipes whose floor ends at base height with an ordinary-thickness slab, so a
# secret nook/ledge can hang off the lip without floating in mid-air.
_NO_ELEVATION = {"step_climb", "drop_run", "bounce_up", "bounce_gap",
                 "fan_lift", "fan_bridge", "ramp_climb"}
# Recipes that end on a 4-wide belt slab; a side nook would overhang the edge.
_BELT_END = {"belt_ride", "belt_fight"}
_PLAIN_FLAT = set(RECIPES) - _NO_ELEVATION - _BELT_END
_ANY_FLAT = set(RECIPES) - _BELT_END

# Motif noun per recipe, used to build a title that reflects the level's
# dominant gimmick instead of a pure index lookup (gw_25 "Frost Ferry" with no
# ferry was the old decoupling bug).
MOTIF_NOUN = {
    "run": "Lane", "gap_hop": "Leap", "step_climb": "Steps",
    "drop_run": "Descent", "ice_lane": "Ice", "ice_turn": "Turn",
    "crumble_cross": "Crumble", "belt_ride": "Belt", "belt_fight": "Belt",
    "ferry": "Ferry", "ferry_pair": "Ferries", "bridge_build": "Bridge",
    "bridge_race": "Bridge", "laser_field": "Lasers", "bounce_up": "Bounce",
    "fan_lift": "Fan", "ramp_climb": "Ramp", "bumper_alley": "Bumpers",
    "slalom": "Weave", "mud_pit": "Tar", "arena": "Ring",
    "patrol_run": "Watch", "sentry_run": "Watch", "key_gate": "Lock",
    "beam_narrow": "Beam", "turn_loop": "Loop", "zigzag": "Zigzag",
    "laser_mover": "Lasers", "dark_crumbles": "Crumble", "veil_glide": "Glide",
    "reef_cannon": "Cannon", "belt_crumble": "Belt", "bounce_gap": "Bounce",
    "fan_bridge": "Fan", "turntable": "Turntable", "jet_run": "Current",
}


def tier_of(index: int, chapter_index: int = 0) -> int:
    base = CHAPTER_BASE_TIER[chapter_index] if chapter_index < len(
        CHAPTER_BASE_TIER) else 0
    if index < 12:
        t = 0
    elif index < 24:
        t = 1
    else:
        t = 2
    return min(2, t + base)


def _motif_ranking(names: list[str]) -> list[str]:
    """Motif nouns for a level, most title-worthy first.

    Frequency decides, but the filler motif ("run" -> Lane) is pushed behind
    every distinctive gimmick: a level titled after its plain running stretch
    is exactly the content-decoupling bug we are fixing. Ties break to the
    earliest first occurrence so the result is deterministic.
    """
    counts: dict[str, int] = {}
    first: dict[str, int] = {}
    for i, n in enumerate(names):
        m = MOTIF_NOUN.get(n, "Lane")
        counts[m] = counts.get(m, 0) + 1
        if m not in first:
            first[m] = i
    return sorted(counts, key=lambda m: (1 if m == "Lane" else 0,
                                         -counts[m], first[m]))


def _title_for(names: list[str], adjectives: list[str], index: int,
               used: set) -> str:
    """A title whose noun reflects the level's most distinctive gimmick.

    Walks the motif ranking and, for each noun, cycles the chapter adjectives
    until an unused combination is found -- so a chapter never repeats a title
    and never falls back to a numbered variant unless every (noun, adjective)
    pair is genuinely exhausted.
    """
    ranking = _motif_ranking(names)
    for noun in ranking:
        for k in range(len(adjectives)):
            cand = f"{adjectives[(index + k) % len(adjectives)]} {noun}"
            if cand not in used:
                used.add(cand)
                return cand
    # Exhausted: numbered variant of the top noun (should not happen in a
    # 48-level chapter with ~10 nouns x 6 adjectives).
    noun = ranking[0] if ranking else "Lane"
    cand = f"{adjectives[index % len(adjectives)]} {noun} {len(used)}"
    used.add(cand)
    return cand


def build_level(chapter: dict, index: int, chapter_index: int,
                used_titles: set) -> tuple[str, dict]:
    rng = random.Random(f"{chapter['prefix']}-{index}")
    tier = tier_of(index, chapter_index)
    segment_count = [3, 4, 5][tier]
    pool = chapter["pool"]

    # G-B2: sample WITHOUT replacement -- a recipe appears at most once per
    # level. The old picker only rejected ADJACENT repeats, so 46/180 levels
    # ran the same recipe twice within one level.
    names: list[str] = rng.sample(pool, segment_count)

    # Evaluate every segment once, in order, so the rng stream is stable.
    results = [RECIPES[name](rng, tier) for name in names]

    # Checkpoints: tier 2 mid-way; tier 1 on 4-segment levels. Built as
    # per-segment blocks so secrets/tips can anchor to a segment boundary.
    mid = segment_count // 2
    blocks: list[list[str]] = []
    total_length = 0.0
    total_wait = 0.0
    hints: list[str] = []
    for i, (seg_lines, length, wait, hint) in enumerate(results):
        block: list[str] = []
        if tier == 2 and i == mid:
            block.append("t.checkpoint()")
        elif tier == 1 and segment_count == 4 and i == 2:
            block.append("t.checkpoint()")
        block.extend(seg_lines)
        blocks.append(block)
        total_length += length
        total_wait += wait
        hints.append(hint)

    # DEPTH: in-level tip for the 3rd+ segment when it introduces a gimmick
    # motif not seen earlier in the level -- teaches the new verb in context.
    # Skipped when the recipe already carries its own tip.
    seen_motifs: set[str] = set()
    for i in range(len(names)):
        m = MOTIF_NOUN.get(names[i], "Lane")
        if i >= 2 and m not in seen_motifs \
                and not any("t.tip(" in l for l in blocks[i]):
            blocks[i].append(f"t.tip(\"{hints[i].capitalize()}\")")
        seen_motifs.add(m)

    # DEPTH: sprinkle the discovery layer the generator used to ignore. Only
    # secret_behind existed; now below/side/guard appear too, anchored to a
    # flat segment so the ledge/nook/patroller has solid ground to sit on.
    secret_kind = None
    if rng.random() < 0.34:
        secret_kind = rng.choice(["behind", "below", "side", "guard"])
        if secret_kind == "behind":
            blocks[0].insert(0, "t.secret_behind()")
        else:
            if secret_kind == "below":
                eligible = [i for i, n in enumerate(names) if n in _PLAIN_FLAT]
            else:
                eligible = [i for i, n in enumerate(names) if n in _ANY_FLAT]
            if eligible:
                i = rng.choice(eligible)
                side = 1 if rng.random() < 0.5 else -1
                if secret_kind == "below":
                    blocks[i].append(f"t.secret_below({side})")
                elif secret_kind == "side":
                    blocks[i].append(f"t.secret_side({side})")
                else:
                    blocks[i].append("t.secret_guard(3.0, 3.6)")
            else:
                blocks[0].insert(0, "t.secret_behind()")

    lines: list[str] = []
    for block in blocks:
        lines.extend(block)

    # Extras for the hard tier.
    extras: list[str] = []
    if tier == 2:
        extras.append(f"t.trap({rng.choice(AILMENTS)})")
    if chapter["prefix"] == "av" and index % 3 == 0:
        extras.append("t.power(PowerUps.Kind.FLARE)")
    if chapter["prefix"] == "gw" and index % 4 == 1:
        extras.append("t.power(PowerUps.Kind.GRIP)")
    if "arena" in names:
        extras.append("t.power(PowerUps.Kind.SHIELD)")

    gold = round(8.0 + total_length / 5.0 + total_wait, 1)
    silver = round(gold * 1.6, 1)

    # Title reflects the dominant gimmick; hint/flavor vary instead of every
    # level in a chapter sharing one line (fixes the title/content decoupling
    # where gw_25 "Frost Ferry" had no ferry).
    title = _title_for(names, chapter["adjectives"], index, used_titles)
    if len(hints) > 1:
        hint_text = f"{hints[0].capitalize()}. " \
                    f"{hints[len(hints) // 2].capitalize()}."
    else:
        hint_text = f"{hints[0].capitalize()}."
    flavors = chapter["flavors"]
    hint_text = f"{hint_text} {flavors[index % len(flavors)]}"

    # Conditions.
    cond_lines: list[str] = []
    if chapter["prefix"] == "av":
        cond_lines.append("dark = true")
        if index % 3 == 1:
            wind_x = 2.0 if (index // 3) % 2 == 0 else -2.0
            cond_lines.append(f"wind = Vector3({_f(wind_x)}, 0.0, 0.0)")
    if chapter["prefix"] == "tr" and index % 4 == 2:
        cond_lines.append("gravity_scale = 0.75")
    if chapter["prefix"] == "ef" and index % 5 == 3:
        cond_lines.append("gravity_scale = 1.2")

    level_id = f"{chapter['prefix']}_{index + 1:02d}"
    doc = (f"Generated ({chapter['name']} {index + 1}/{LEVELS_PER_CHAPTER}, "
           f"tier {tier}): " + ", ".join(names) + ".")

    out: list[str] = []
    out.append("extends LevelDef")
    out.append(f"## {doc}")
    out.append("")
    out.append("")
    out.append("func _init() -> void:")
    out.append(f"\tid = &\"{level_id}\"")
    out.append(f"\ttitle = \"{title}\"")
    out.append(f"\thint = \"{hint_text}\"")
    out.append(f"\tbiome = preload(\"res://resources/biomes/{chapter['biome']}.tres\")")
    out.append(f"\tgold_time = {_f(gold)}")
    out.append(f"\tsilver_time = {_f(silver)}")
    for cond in cond_lines:
        out.append(f"\t{cond}")
    out.append("")
    out.append("")
    out.append("func build(b: LevelBuilder) -> void:")
    out.append("\tvar t := Trail.new(b)")
    out.append("\tt.start()")
    for line in lines:
        out.append(f"\t{line}")
    for extra in extras:
        out.append(f"\t{extra}")
    out.append("\tt.finish()")
    # Deterministic per-level scenery seed (mesh-only, probe-invisible).
    chapter_seed = chapter_index * 1000 + index + 7
    out.append(f"\tb.scenery({chapter_seed})")
    out.append("")

    report = {
        "id": level_id, "names": names, "title": title,
        "secret": secret_kind, "tier": tier,
        "tips": sum(1 for b in blocks for l in b if l.startswith("t.tip(")),
    }
    return "\n".join(out), report


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--out", default=str(DEFS_DIR))
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()
    out_dir = Path(args.out)

    count = 0
    reports: list[dict] = []
    for chapter_index, chapter in enumerate(CHAPTERS):
        used_titles: set = set()
        for index in range(LEVELS_PER_CHAPTER):
            text, report = build_level(chapter, index, chapter_index,
                                       used_titles)
            path = out_dir / f"{chapter['prefix']}_{index + 1:02d}.gd"
            if not args.dry_run:
                path.write_text(text, encoding="utf-8", newline="\n")
            count += 1
            reports.append(report)

    # --- Verification summary (G-B2 / G-B1 / DEPTH) -------------------------
    repeats = sum(1 for r in reports
                  if len(set(r["names"])) != len(r["names"]))
    by_chapter: dict[str, set] = {}
    for r in reports:
        by_chapter.setdefault(r["id"].split("_")[0], set()).update(r["names"])
    other: set = set()
    for p, s in by_chapter.items():
        if p != "av":
            other |= s
    av_unique = sorted(by_chapter.get("av", set()) - other)
    secrets: dict = {}
    for r in reports:
        if r["secret"]:
            secrets[r["secret"]] = secrets.get(r["secret"], 0) + 1
    tips = sum(r["tips"] for r in reports)
    titles = [r["title"] for r in reports]

    print(f"generated {count} level defs into {out_dir}")
    print(f"VERIFY intra-level repeats: {repeats} (must be 0)")
    print(f"VERIFY av-unique recipes: {av_unique}")
    print(f"VERIFY secret kinds used: {secrets}")
    print(f"VERIFY in-level tips placed: {tips}")
    print(f"VERIFY distinct titles: {len(set(titles))}/{len(titles)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
