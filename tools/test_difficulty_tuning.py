#!/usr/bin/env python3
"""RED/GREEN gate for 005-marble difficulty easing (cykgames, 2026-12-12).

User complaint: "滾球遊戲難度太高，一定會掉落" (too hard, you always fall).
The falls come from feel/tolerance, not (verified) layout:

  - max_speed 13 m/s on 6-wide platforms = 0.46 s to cross, brutal on phone
    -> eased to 12.0; flat-jump reach 12.0 x 0.75 s = 9.0 still clears the
       widest authored gaps, so easing speed does not create impossible gaps
  - coyote_time 0.12 s and jump_buffer 0.14 s are tight for touch
  - camera follow_rate 1.5 / cone 110 deg lags behind, causing mis-steer

NOTE: the geometry probe (tools/difficulty_probe.gd) is heuristic. As of
R3 (2026-12-13) it scales the jump budget by each level's gravity_scale
(reach = max_speed * 2 * jump_speed / (gravity * scale), parsed from
marble.gd), so low-gravity levels no longer emit false flags. The hard
verdict is UNREACHABLE (route-aware BFS from start to finish); the old
pairwise WIDE_GAP band is now WIDE_GAP_WARN (informational). As of R2
(2026-12-13) jump-boost pickups are modelled as a jump_speed multiplier
(SUPER_JUMP vy x1.85 -> apex x3.42; DOUBLE_JUMP vy x1.71) and Fan counts
as an assist. It still cannot certify "no impossible gaps" by itself;
that needs a Godot run.

This test pins the eased constants. It FAILS on the unmodified source (RED)
and PASSES after the tuning (GREEN). Pure static parse -- no Godot needed.
The air_push check is a regression guard (air_push is already 8.0, far above
the 2.8 floor), NOT an easing target -- it was never 2.2.
"""
import re
import sys
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent
MARBLE = REPO / "player" / "marble.gd"
CAMERA = REPO / "game" / "game_camera.gd"
PROBE = REPO / "tools" / "difficulty_probe.gd"
GAME = REPO / "game" / "game.gd"

# (file, var, predicate, human)
CHECKS = [
    (MARBLE, "max_speed", lambda v: v <= 12.0, "max_speed <= 12.0 (control on phone)"),
    (MARBLE, "coyote_time", lambda v: v >= 0.18, "coyote_time >= 0.18 (edge grace)"),
    (MARBLE, "jump_buffer_time", lambda v: v >= 0.20, "jump_buffer >= 0.20 (input grace)"),
    (MARBLE, "air_push", lambda v: v >= 2.8, "air_push >= 2.8 (mid-air recovery)"),
    (CAMERA, "follow_rate", lambda v: v >= 2.0, "follow_rate >= 2.0 (snappier cam)"),
    (CAMERA, "follow_cone", lambda v: v >= 125.0, "follow_cone >= 125 deg (less mis-steer)"),
]


def grab(path: Path, var: str):
    text = path.read_text(encoding="utf-8")
    # Handles "@export var X = 110.0", "@export_range(...) var X = deg_to_rad(110.0)".
    m = re.search(r"^@export(?:_range\([^)]*\))? var %s[^=]*=\s*(?:deg_to_rad\()?([0-9.]+)"
                  % re.escape(var), text, re.MULTILINE)
    return float(m.group(1)) if m else None


def grab_const(path: Path, name: str):
    text = path.read_text(encoding="utf-8")
    # Handles "const NAME := 2.0".
    m = re.search(r"^const %s\s*:=\s*([0-9.]+)" % re.escape(name), text, re.MULTILINE)
    return float(m.group(1)) if m else None


def main() -> int:
    fails = 0
    for path, var, pred, human in CHECKS:
        val = grab(path, var)
        ok = val is not None and pred(val)
        print("%s %s=%s  (%s)" % ("PASS" if ok else "FAIL", var,
                                  val if val is not None else "MISSING", human))
        if not ok:
            fails += 1
    # R2 review (code3 LOW): MAX_FOLLOW_YAW_RATE was not pinned. It is the
    # anti-motion-sickness clamp on the auto-follow yaw rate; if it regressed
    # to a large value the camera would whip ~287 deg/s and induce nausea.
    cam_text = CAMERA.read_text(encoding="utf-8")
    # Feel pass v2 (2026-12-23, user: "too hard, always falls off"): a second
    # easing round on the grip assist, the camera and the fall penalty.
    ok = (grab_const(MARBLE, "COAST_BRAKE") or 0.0) >= 4.0
    print("%s COAST_BRAKE=%s  (>= 4.0, letting go of the stick stops the marble)" %
          ("PASS" if ok else "FAIL", grab_const(MARBLE, "COAST_BRAKE")))
    if not ok:
        fails += 1
    ok = (grab_const(MARBLE, "SIDE_BRAKE") or 0.0) >= 5.0
    print("%s SIDE_BRAKE=%s  (>= 5.0, turns do not slide off the platform)" %
          ("PASS" if ok else "FAIL", grab_const(MARBLE, "SIDE_BRAKE")))
    if not ok:
        fails += 1
    ok = (grab_const(MARBLE, "REVERSE_PUSH") or 0.0) >= 2.4
    print("%s REVERSE_PUSH=%s  (>= 2.4, pulling back from an edge bites)" %
          ("PASS" if ok else "FAIL", grab_const(MARBLE, "REVERSE_PUSH")))
    if not ok:
        fails += 1
    ok = (grab_const(MARBLE, "LEVEL_NORMAL_Y") or 1.0) <= 0.94
    print("%s LEVEL_NORMAL_Y=%s  (<= 0.94, mild ramps get the brake assist)" %
          ("PASS" if ok else "FAIL", grab_const(MARBLE, "LEVEL_NORMAL_Y")))
    if not ok:
        fails += 1
    ok = "target.is_steering()" in cam_text
    print("%s camera holds still while the stick is held (world-fixed steering)" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    game_text = GAME.read_text(encoding="utf-8")
    marble_text = MARBLE.read_text(encoding="utf-8")
    ok = ("_remember_safe_ground(" in game_text
          and "on_stable_ground()" in game_text
          and "func on_stable_ground()" in marble_text)
    print("%s fall respawns at the last solid ground (safe-ground memory)" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    yaw_rate = grab_const(CAMERA, "MAX_FOLLOW_YAW_RATE")
    ok = yaw_rate is not None and yaw_rate <= 2.5
    print("%s MAX_FOLLOW_YAW_RATE=%s  (<= 2.5 rad/s, anti-whip)" %
          ("PASS" if ok else "FAIL", yaw_rate if yaw_rate is not None else "MISSING"))
    if not ok:
        fails += 1
    # The clamp must actually use the const (regression guard).
    ok_clamp = ("clampf(step, -MAX_FOLLOW_YAW_RATE * delta, "
                "MAX_FOLLOW_YAW_RATE * delta)" in cam_text)
    print("%s auto-follow yaw clamp uses MAX_FOLLOW_YAW_RATE" %
          ("PASS" if ok_clamp else "FAIL"))
    if not ok_clamp:
        fails += 1
    # R3 (user ruling 2026-12-13): the probe used a FIXED 9.0 reach, so
    # low-gravity levels (moonwalk gravity_scale=0.35, real reach ~25.7)
    # produced false flags forever. The probe must scale the jump budget by
    # the level's actual gravity_scale. Anchors are falsifiable: each fails
    # if the corresponding fix is reverted (R2 review code_1: the old string
    # existence checks passed even with _jump_budget reverted to a constant).
    probe_text = PROBE.read_text(encoding="utf-8")
    # gravity_scale must actually feed the gravity computation.
    ok = "DEFAULT_GRAVITY_FALLBACK)) * gravity_scale" in probe_text
    print("%s probe gravity computation multiplies by gravity_scale" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    # reach must be derived from jump_speed/gravity (airtime formula), not a
    # fixed constant.
    ok = ("2.0 * jump_speed / g" in probe_text and "max_speed * airtime" in
          probe_text)
    print("%s probe computes reach from jump_speed/gravity airtime" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    # REACH_MARGIN must scale the computed airtime (not a fixed 6.5 band).
    ok = "airtime * REACH_MARGIN" in probe_text
    print("%s jump reach scaled by airtime * REACH_MARGIN" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    # R3: route-aware BFS verdict. _route_check must be CALLED and the BFS
    # must gate on seen[finish_idx] (not just the word "UNREACHABLE" present).
    ok = ("_route_check(platforms" in probe_text and "seen[finish_idx]" in
          probe_text)
    print("%s probe has route-aware BFS gating on seen[finish_idx]" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    ok = ("builder.start_position" in probe_text and "builder.finish" in
          probe_text)
    print("%s route check uses builder.start_position/finish" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    # R2 (review code_1): jump-boost must be modelled as a jump_speed
    # multiplier (SUPER_JUMP 1.85 / DOUBLE_JUMP 1.71), NOT the old flat 2.2x
    # that under-modelled SUPER_JUMP apex and mis-flagged lead_boots.
    ok = ("SUPER_JUMP_VY_MULT" in probe_text and "DOUBLE_JUMP_VY_MULT" in
          probe_text and "vy_mult = SUPER_JUMP_VY_MULT" in probe_text)
    print("%s probe models jump-boost as vy multiplier (SUPER 1.85/DJ 1.71)" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    ok = "boost_mult = 2.2" not in probe_text
    print("%s old flat 2.2x boost model removed" % ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    # R2 (review code_1): Fan (wind/updraft) must count as an assist, else
    # updraft_2 read UNREACHABLE (false positive).
    ok = "node is Fan" in probe_text
    print("%s Fan counts as a gap assist" % ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    # W1x (2026-12-13): level expansion 240 -> 300 total. Five generated
    # chapters grow 36 -> 48 levels each (240 generated + 60 hand-written).
    # Static parse only: generator constant, catalog constant, page titles,
    # and the defs actually on disk.
    GEN = REPO / "tools" / "gen_levels.py"
    CATALOG = REPO / "levels" / "level_catalog.gd"
    DEFS = REPO / "levels" / "defs"
    gen_text = GEN.read_text(encoding="utf-8")
    cat_text = CATALOG.read_text(encoding="utf-8")
    m = re.search(r"^LEVELS_PER_CHAPTER\s*=\s*(\d+)", gen_text, re.MULTILINE)
    lpc = int(m.group(1)) if m else None
    ok = lpc == 48
    print("%s gen_levels LEVELS_PER_CHAPTER=%s (== 48)" %
          ("PASS" if ok else "FAIL", lpc))
    if not ok:
        fails += 1
    m = re.search(r"^const GENERATED_PER_CHAPTER\s*:=\s*(\d+)", cat_text,
                  re.MULTILINE)
    gpc = int(m.group(1)) if m else None
    ok = gpc == 48
    print("%s catalog GENERATED_PER_CHAPTER=%s (== 48)" %
          ("PASS" if ok else "FAIL", gpc))
    if not ok:
        fails += 1
    m = re.search(r"const PAGE_TITLES: Array\[String\] = \[(.*?)\]",
                  cat_text, re.DOTALL)
    page_titles = re.findall(r'"([^"]+)"', m.group(1)) if m else []
    ok = len(page_titles) == 25
    print("%s PAGE_TITLES entries=%d (== 25: 5 hand + 5 chapters x 4 pages)" %
          ("PASS" if ok else "FAIL", len(page_titles)))
    if not ok:
        fails += 1
    m = re.search(r"const SCRIPTS: Array\[GDScript\] = \[(.*?)\]",
                  cat_text, re.DOTALL)
    hand_scripts = len(re.findall(r"preload\(", m.group(1))) if m else 0
    ok = hand_scripts == 60
    print("%s hand-written SCRIPTS preloads=%d (== 60)" %
          ("PASS" if ok else "FAIL", hand_scripts))
    if not ok:
        fails += 1
    ok = hand_scripts + 5 * (gpc or 0) == 300
    print("%s catalog arithmetic %d + 5*%s == 300" %
          ("PASS" if ok else "FAIL", hand_scripts, gpc))
    if not ok:
        fails += 1
    defs = sorted(p.name for p in DEFS.glob("*.gd"))
    ok = len(defs) == 300
    print("%s defs on disk=%d (== 300)" % ("PASS" if ok else "FAIL", len(defs)))
    if not ok:
        fails += 1
    per_prefix = {p: sum(1 for f in defs if f.startswith(p + "_"))
                  for p in ("gw", "vd", "ef", "tr", "av")}
    ok = all(v == 48 for v in per_prefix.values())
    print("%s generated defs per prefix=%s (all == 48)" %
          ("PASS" if ok else "FAIL", per_prefix))
    if not ok:
        fails += 1
    total = len(CHECKS) + 18 + 6
    print("RESULT=%s fails=%d/%d" % ("PASS" if fails == 0 else "FAIL",
                                     fails, total))
    return 0 if fails == 0 else 1


if __name__ == "__main__":
    sys.exit(main())