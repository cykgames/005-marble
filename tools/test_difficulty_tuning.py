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
marble.gd), so low-gravity levels no longer emit false WIDE_GAP flags.
WIDE_GAP is now the hard impossible-gap flag (gap > reach * 0.9); the old
conservative 6.5 band is WIDE_GAP_WARN. It still cannot certify "no
impossible gaps" by itself; that needs a Godot run.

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
    # produced false WIDE_GAP flags forever. The probe must scale the jump
    # budget by the level's actual gravity_scale.
    probe_text = PROBE.read_text(encoding="utf-8")
    ok = "gravity_scale" in probe_text
    print("%s probe reads level gravity_scale" % ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    ok = ("jump_speed" in probe_text and "default_gravity" in probe_text
          and "reach" in probe_text)
    print("%s probe computes reach from jump_speed/gravity/scale" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    ok = "* REACH_MARGIN" in probe_text
    print("%s jump reach scaled by REACH_MARGIN (not fixed 6.5)" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    # R3 (user ruling 2026-12-13): pairwise gap scanning flags cross-branch
    # platforms as WIDE_GAP (lock_and_key: 4/4 flags were cross-branch). The
    # probe must do a route-aware BFS from start to finish and only call a
    # level impossible (UNREACHABLE) when the finish platform is truly not
    # reachable within the gravity-scaled jump budget.
    ok = "UNREACHABLE" in probe_text and "_route_check" in probe_text
    print("%s probe has route-aware BFS (UNREACHABLE verdict)" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    ok = "start_position" in probe_text and "finish" in probe_text
    print("%s route check uses builder start_position/finish" %
          ("PASS" if ok else "FAIL"))
    if not ok:
        fails += 1
    total = len(CHECKS) + 7
    print("RESULT=%s fails=%d/%d" % ("PASS" if fails == 0 else "FAIL",
                                     fails, total))
    return 0 if fails == 0 else 1


if __name__ == "__main__":
    sys.exit(main())