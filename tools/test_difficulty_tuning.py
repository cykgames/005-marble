#!/usr/bin/env python3
"""RED/GREEN gate for 005-marble difficulty easing (cykgames, 2026-12-12).

User complaint: "滾球遊戲難度太高，一定會掉落" (too hard, you always fall).
Geometry probe (tools/difficulty_probe.gd, 60/60 levels) found NO impossible
gaps -- every WIDE_GAP flag was a false positive (mid-platform, rotated AABB,
or bridge assist). So the falls come from feel/tolerance, not layout:

  - max_speed 13 m/s on 6-wide platforms = 0.46 s to cross, brutal on phone
  - coyote_time 0.12 s and jump_buffer 0.14 s are tight for touch
  - air_push 2.2 gives weak mid-air recovery
  - camera follow_rate 1.5 / cone 110 deg lags behind, causing mis-steer

This test pins the eased constants. It FAILS on the unmodified source (RED)
and PASSES after the tuning (GREEN). Pure static parse -- no Godot needed.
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