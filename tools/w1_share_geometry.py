"""W1: point the gimmicks' fixed geometry at the shared mesh/material caches.

Every gimmick used to build its own copy of a mesh that never changes shape, so
twenty gems in a level were twenty meshes and twenty materials and Godot could
batch none of them. The replacements below are one-for-one: same shape, same
colour, same position, one object instead of one per instance.

Materials are only shared where the owning script never writes to them. A boost
pad that pulses its own emission keeps its own material, and this script leaves
it alone.
"""
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

EDITS = {
    "gimmicks/gem.gd": [
        ("""	# Six sides and two rings turns a sphere into a cut stone.
	var stone := SphereMesh.new()
	stone.radius = 0.34
	stone.height = 0.9
	stone.radial_segments = 6
	stone.rings = 2
	_mesh = Mats.mesh(stone, Mats.glow(color, 0.45), Vector3.UP * HOVER)""",
         """	# Six sides and two rings turns a sphere into a cut stone. One mesh and one
	# material per colour for the whole game: a level's twenty gems batch.
	_mesh = Mats.mesh(Mats.sphere_shared(0.34, 6, 2, 0.9),
			Mats.glow_shared(color, 0.45), Vector3.UP * HOVER)"""),
    ],
    "gimmicks/bumper.gd": [
        ("""	var post := CylinderMesh.new()
	post.top_radius = 0.6
	post.bottom_radius = 0.6
	post.height = 1.0
	_mesh = Mats.mesh(post, Mats.glow(Color(1.0, 0.35, 0.45), 0.9), Vector3.UP * 0.5)
	add_child(_mesh)
	var cap := CylinderMesh.new()
	cap.top_radius = 0.72
	cap.bottom_radius = 0.72
	cap.height = 0.2
	add_child(Mats.mesh(cap, Mats.solid(Color(0.95, 0.95, 1.0), 0.3), Vector3.UP * 1.1))""",
         """	_mesh = Mats.mesh(Mats.cylinder_shared(0.6, 0.6, 1.0, 14),
			Mats.glow_shared(Color(1.0, 0.35, 0.45), 0.9), Vector3.UP * 0.5)
	add_child(_mesh)
	add_child(Mats.mesh(Mats.cylinder_shared(0.72, 0.72, 0.2, 14),
			Mats.solid_shared(Color(0.95, 0.95, 1.0), 0.3), Vector3.UP * 1.1))"""),
    ],
    "gimmicks/boost_pad.gd": [
        ("""	var plate := BoxMesh.new()
	plate.size = Vector3(2.4, 0.06, 3.0)
	add_child(Mats.mesh(plate, Mats.solid(Color(0.08, 0.12, 0.14), 0.4), Vector3.UP * 0.03))
	_material = Mats.glow(Color(0.3, 1.0, 0.6), 1.6)
	for index in 3:
		var arrow := PrismMesh.new()
		arrow.size = Vector3(1.5, 0.7, 0.05)
		var chevron := Mats.mesh(arrow, _material, Vector3(0.0, 0.09, 0.95 - index * 0.95))""",
         """	add_child(Mats.mesh(Mats.box_shared(Vector3(2.4, 0.06, 3.0)),
			Mats.solid_shared(Color(0.08, 0.12, 0.14), 0.4), Vector3.UP * 0.03))
	# The arrows pulse together, so they share one material -- but it is this
	# pad's own, written to every frame. A shared material cannot be pulsed.
	_material = Mats.glow(Color(0.3, 1.0, 0.6), 1.6)
	for index in 3:
		var chevron := Mats.mesh(Mats.prism_shared(Vector3(1.5, 0.7, 0.05)),
				_material, Vector3(0.0, 0.09, 0.95 - index * 0.95))"""),
    ],
    "gimmicks/bounce_pad.gd": [
        ("""	var base := CylinderMesh.new()
	base.top_radius = 1.25
	base.bottom_radius = 1.25
	base.height = 0.1
	add_child(Mats.mesh(base, Mats.solid(Color(0.1, 0.1, 0.16), 0.4), Vector3.UP * 0.05))
	var cap := CylinderMesh.new()
	cap.top_radius = 0.95
	cap.bottom_radius = 1.1
	cap.height = 0.22
	_cap = Mats.mesh(cap, Mats.glow(Color(1.0, 0.45, 0.75), 1.2), Vector3.UP * 0.2)""",
         """	add_child(Mats.mesh(Mats.cylinder_shared(1.25, 1.25, 0.1, 18),
			Mats.solid_shared(Color(0.1, 0.1, 0.16), 0.4), Vector3.UP * 0.05))
	# The squash tween moves the cap node, not its material, so the cap's glow
	# can be shared with every other bounce pad in the game.
	_cap = Mats.mesh(Mats.cylinder_shared(0.95, 1.1, 0.22, 18),
			Mats.glow_shared(Color(1.0, 0.45, 0.75), 1.2), Vector3.UP * 0.2)"""),
    ],
    "gimmicks/conveyor.gd": [
        ("""	var plate := BoxMesh.new()
	plate.size = Vector3(size.x, 0.05, size.y)
	add_child(Mats.mesh(plate, Mats.solid(Color(0.1, 0.11, 0.14), 0.5, 0.3), Vector3.UP * 0.03))
	var arrow := PrismMesh.new()
	arrow.size = Vector3(size.x * 0.55, 0.5, 0.04)""",
         """	add_child(Mats.mesh(Mats.box_shared(Vector3(size.x, 0.05, size.y)),
			Mats.solid_shared(Color(0.1, 0.11, 0.14), 0.5, 0.3), Vector3.UP * 0.03))
	var arrow := PrismMesh.new()
	arrow.size = Vector3(size.x * 0.55, 0.5, 0.04)"""),
    ],
}


def main() -> int:
    for relative, pairs in EDITS.items():
        path = ROOT / relative
        text = path.read_text(encoding="utf-8")
        for old, new in pairs:
            if old not in text:
                print("MISS", relative)
                return 1
            text = text.replace(old, new, 1)
        path.write_text(text, encoding="utf-8", newline="\n")
        print("patched", relative)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
