#!/usr/bin/env python3
"""RED/GREEN gate for 005-marble difficulty easing (cykgames, 2026-12-12).

User complaint: "滾球遊戲難度太高，一定會掉落" (too hard, you always fall).
The falls come from feel/tolerance, not (verified) layout:

  - max_speed 13 m/s on 6-wide platforms = 0.46 s to cross, brutal on phone
    -> eased to 12.0; flat-jump reach 12.0 x 0.75 s = 9.0 still clears the
       widest authored gaps, so easing speed does not create impossible gaps
  - coyote_time 0.12 s and jump_buffer 0.14 s are tight for touch
  - camera follow_rate 1.5 / cone 110 deg lags behind, causing mis-steer

NOTE: the geometry probe (tools/difficulty_probe.gd) is heuristic and emits
false WIDE_GAP flags (mid-platform, rotated AABB, (0,0) midpoints). It cannot
by itself certify "no impossible gaps"; that needs a Godot run (BUILD_UNVERIFIED
on this box). WIDE_GAP_LIMIT is a conservative flag, not a reach model.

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


def main() -> int:
    fails = 0
    for path, var, pred, human in CHECKS:
        val = grab(path, var)
        ok = val is not None and pred(val)
        print("%s %s=%s  (%s)" % ("PASS" if ok else "FAIL", var,
                                  val if val is not None else "MISSING", human))
        if not ok:
            fails += 1
    print("RESULT=%s fails=%d/%d" % ("PASS" if fails == 0 else "FAIL",
                                     fails, len(CHECKS)))
    return 0 if fails == 0 else 1


if __name__ == "__main__":
    sys.exit(main())