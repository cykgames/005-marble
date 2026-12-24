class_name Scenery
extends RefCounted
## The world that stands around the course, one recipe per biome.
##
## Before this, every biome got the same twenty-four props — a mix of boxes,
## cylinders and spheres — with only the colours swapped. Walking a level meant
## recognising it from the fog tint alone. Now each biome has its own geometry:
## a meadow gets hedges and a stone arch, a foundry gets smokestacks and
## gantries, a reef gets coral fans and kelp, a storm gets wreckage hanging in
## the air. Turn the colours off and you can still tell them apart.
##
## Two rules keep this out of the game's way:
##
## * **No collision, ever.** Nothing here is a [CollisionObject3D], so the
##   difficulty probe cannot see it and a level cannot become harder because a
##   pretty rock was added. The props sit outside the course bounds on purpose.
## * **Batched.** Every prop is decomposed into instances of a handful of shared
##   unit meshes, and each (mesh, material) pair becomes one
##   [MultiMeshInstance3D]. A foundry's thirty-odd props are five draw calls,
##   not thirty — which is the whole reason the counts could be raised.
##
## Placement is driven by [param seed] (the level index), so a level's skyline is
## the same every time it is loaded.

## VFX v2: the shared kit, for lit prop materials and contact-shadow blobs.
const GlowFx = preload("res://fx/glow_fx.gd")

## One prop recipe: how many of each kind a biome places. The counts are the
## look; the batching means they are not a frame-rate cost.
const RECIPES := {
	Biome.SceneryStyle.GARDEN: [
		["tree", 6], ["bush", 6], ["flower", 4], ["arch", 2], ["hay", 3],
		["rock", 3], ["signpost", 2]],
	Biome.SceneryStyle.JUNGLE: [
		["canopy_tree", 6], ["fern", 6], ["liana", 5], ["mushroom", 4]],
	Biome.SceneryStyle.MESA: [
		["dune", 5], ["mesa", 4], ["cactus", 4], ["arch", 2]],
	Biome.SceneryStyle.CANYON: [
		["hoodoo", 5], ["butte", 4], ["scree", 4], ["arch", 2]],
	Biome.SceneryStyle.SPIRES: [
		["spire", 6], ["drift", 5], ["dead_tree", 3], ["disc", 3]],
	Biome.SceneryStyle.MONOLITH: [
		["monolith", 5], ["island", 4], ["mound", 4], ["crater", 3]],
	Biome.SceneryStyle.BEACON: [
		["lantern", 6], ["monolith", 4], ["tower", 3], ["pillar", 3]],
	Biome.SceneryStyle.ORCHARD: [
		["tree", 4], ["fence", 4], ["terrace", 3], ["windmill", 3], ["hay", 2]],
	Biome.SceneryStyle.FORGE: [
		["chimney", 5], ["gear", 4], ["mound", 4], ["channel", 3]],
	Biome.SceneryStyle.INDUSTRY: [
		["smokestack", 5], ["pipe", 4], ["gear", 3], ["gantry", 3]],
	Biome.SceneryStyle.PRISM: [
		["crystal", 6], ["pillar", 4], ["pane", 4]],
	Biome.SceneryStyle.CURTAIN: [
		["beam", 5], ["ribbon", 4], ["crystal", 4]],
	Biome.SceneryStyle.CORAL: [
		["coral", 6], ["kelp", 5], ["ring", 4], ["mound", 3]],
	Biome.SceneryStyle.HARBOUR: [
		["buoy", 4], ["pylon", 4], ["jetty", 3], ["breakwater", 3]],
	Biome.SceneryStyle.DEBRIS: [
		["shard", 6], ["column", 4], ["rod", 4], ["windbreak", 3]],
}

## Props short enough to stand at the very edge of the course without hiding
## any of it. Everything else is placed far enough away to stay a skyline.
const LOW_KINDS: Array[String] = [
	"bush", "flower", "hay", "fern", "mushroom", "scree", "drift", "dune",
	"disc", "mound", "kelp", "coral", "ring", "breakwater", "fence", "cactus",
]
## VFX v2: kinds that hang in the air or lie flat as a veil — they get no
## contact-shadow blob, because there is no ground under them to ground them.
const FLOATING_KINDS: Array[String] = ["island", "shard", "disc"]

var _buckets: Dictionary = {}
var _kinds := {}
var _instances := 0
var _structure: Material
var _rock: Material
var _foliage: Material
var _bark: Material
var _accent: Material
var _veil: Material
## VFX v2: one shared contact-shadow material for the AO blobs under props.
var _ao: Material


## Builds the ring of props around a finished course and returns what it made:
## [code]{"style", "instances", "batches", "kinds"}[/code].
static func build(parent: Node3D, biome: Biome, seed: int, span: Vector3,
		center: Vector3) -> Dictionary:
	var scenery := Scenery.new(biome)
	var node := Node3D.new()
	node.name = "Scenery"
	parent.add_child(node)
	var rng := RandomNumberGenerator.new()
	rng.seed = 0x51 + seed * 7919
	var recipe: Array = RECIPES.get(biome.scenery_style, RECIPES[Biome.SceneryStyle.GARDEN])
	var scale_out := 1.0 + float(biome.structure_amount) / 40.0
	var placed := 0
	for entry in recipe:
		var kind: String = entry[0]
		var wanted := int(round(float(entry[1]) * scale_out))
		for _index in wanted:
			scenery._place_prop(kind, rng, span, center)
			placed += 1
	var batches := scenery._flush(node)
	return {
		"style": int(biome.scenery_style),
		"instances": scenery._instances,
		"batches": batches,
		"kinds": PackedStringArray(scenery._kinds.keys()),
	}


## How far a ray leaving the middle of the course along [param direction] has
## to travel before it is clear of the course's bounding box.
static func _clear_of(span: Vector3, direction: Vector3) -> float:
	var half := span * 0.5
	var along_x := absf(half.x / maxf(absf(direction.x), 0.0001))
	var along_z := absf(half.z / maxf(absf(direction.z), 0.0001))
	return maxf(along_x, along_z)


func _init(biome: Biome) -> void:
	# Shared materials: one per colour and roughness for the whole level, and
	# every prop in the level points at the same handful of objects.
	# VFX v2: lit_mat instead of flat solid — triplanar grain + bump + a faint
	# rim, so a boulder or a trunk carries a skin and a lit edge instead of a
	# flat colour card. Still one material per kind per level: six objects.
	_structure = GlowFx.lit_mat(biome.structure_color, 0.86, 0.2, 0.7)
	_rock = GlowFx.lit_mat(biome.rock_color, 0.9, 0.22, 0.8)
	_foliage = GlowFx.lit_mat(biome.foliage_color, 0.82, 0.16, 0.9)
	_bark = GlowFx.lit_mat(biome.bark_color, 0.9, 0.14, 1.1)
	var accent := biome.accent_color
	if accent.a <= 0.0:
		accent = biome.mote_color
	_accent = Mats.glow_shared(accent, maxf(0.5, biome.accent_energy * 1.6))
	_veil = Mats.ghost_shared(accent, 0.16)
	_ao = GlowFx.shadow_mat(0.32)


# --- Placement ---------------------------------------------------------------


## One prop, somewhere around the edge of the course. Props sit outside the
## play area: the ring starts past the course bounds and runs out to twice that.
func _place_prop(kind: String, rng: RandomNumberGenerator, span: Vector3,
		center: Vector3) -> void:
	_kinds[kind] = true
	var angle := rng.randf() * TAU
	var dir := Vector3(cos(angle), 0.0, sin(angle))
	# Two bands instead of one. Everything used to land at least six units clear
	# of the course and out to twice its size again, which left a bare moat all
	# the way round and pushed most of the scenery too far off to read as
	# anything but a silhouette. The low props now also fill the ring right at
	# the edge of the course; the tall stuff keeps its distance and stays the
	# skyline. Distances are measured to the edge of the bounding box along the
	# prop's own bearing, so a long thin course does not get bushes on its
	# platforms just because its corners are far out.
	var clear := _clear_of(span, dir)
	var low := LOW_KINDS.has(kind)
	var out := clear + (2.5 if low else 6.0) \
			+ rng.randf() * maxf(7.0 if low else 18.0, clear * (0.4 if low else 0.9))
	var at := center + Vector3(dir.x * out, 0.0, dir.z * out)
	var size := 0.75 + rng.randf() * 0.9
	var yaw := rng.randf_range(-0.6, 0.6)
	# VFX v2: a soft contact-shadow blob under everything that stands on the
	# ground, so props sit in the world instead of hovering over it. One shared
	# quad mesh + one shared material: the whole level's AO is a single extra
	# batch. Floating kinds (islands, shards, veils) get none.
	if not FLOATING_KINDS.has(kind):
		_put(_quad(), _ao, at + Vector3.UP * 0.03,
				Vector3(2.6 * size, 2.6 * size, 1.0), Vector3(-PI / 2.0, 0.0, 0.0))
	match kind:
		"tree":
			_tree(at, size, rng, false)
		"canopy_tree":
			_tree(at, size * 1.5, rng, true)
		"bush":
			for index in 3:
				_put(_sphere(), _foliage, at + Vector3(rng.randf_range(-1.0, 1.0),
						0.25 + index * 0.2, rng.randf_range(-1.0, 1.0)),
						Vector3.ONE * (1.1 - index * 0.25))
		"flower":
			_ring_of(at, size, rng, 6, Vector3(0.16, 0.5, 0.16), _accent)
		"hay":
			_put(_cylinder(), _bark, at + Vector3.UP * 0.4, Vector3(2.0, 0.8, 2.0),
					Vector3(0.0, yaw, 0.0))
		# VFX v2: a cluster of boulders and a waymarker post, so a meadow edge
		# has something to read besides grass. Both batch like every other prop.
		"rock":
			for index in 3:
				_put(_sphere(), _rock, at + Vector3(rng.randf_range(-1.2, 1.2),
						0.3 + index * 0.15, rng.randf_range(-1.2, 1.2)),
						Vector3.ONE * (1.4 - index * 0.35) * size,
						Vector3(rng.randf() * 0.4, yaw + index, rng.randf() * 0.4))
		"signpost":
			_put(_box(), _bark, at + Vector3.UP * 1.1, Vector3(0.18, 2.2, 0.18))
			_put(_box(), _bark, at + Vector3.UP * 1.9, Vector3(1.6, 0.42, 0.1),
					Vector3(0.0, yaw, 0.0))
			_put(_box(), _bark, at + Vector3.UP * 1.45, Vector3(1.2, 0.36, 0.1),
					Vector3(0.0, yaw + 0.5, 0.0))
		"arch":
			_arch(at, size, yaw)
		"fern":
			for index in 5:
				var leaf_yaw := float(index) / 5.0 * TAU
				_put(_box(), _foliage, at + Vector3(cos(leaf_yaw) * 0.5, 0.55,
						sin(leaf_yaw) * 0.5), Vector3(0.22, 1.3, 0.5),
						Vector3(sin(leaf_yaw) * 0.5, leaf_yaw, -cos(leaf_yaw) * 0.5))
		"liana":
			_put(_capsule(), _bark, at + Vector3.UP * 3.0, Vector3(0.35, 7.0, 0.35))
			for index in 3:
				_put(_capsule(), _foliage, at + Vector3(rng.randf_range(-1.2, 1.2),
						2.4, rng.randf_range(-1.2, 1.2)),
						Vector3(0.14, 3.4 + rng.randf() * 2.0, 0.14))
		"mushroom":
			_put(_cylinder(), _bark, at + Vector3.UP * 0.5, Vector3(0.35, 1.0, 0.35))
			_put(_cone(), _accent, at + Vector3.UP * 1.2, Vector3(1.5, 0.8, 1.5))
		"dune":
			_put(_sphere(), _rock, at + Vector3.UP * 0.2,
					Vector3(7.0 * size, 1.6 * size, 5.0 * size))
		"drift":
			_put(_sphere(), _structure, at + Vector3.UP * 0.2,
					Vector3(6.0 * size, 1.2 * size, 4.4 * size))
		"mesa":
			_put(_box(), _structure, at + Vector3.UP * 2.2 * size,
					Vector3(9.0 * size, 4.4 * size, 7.0 * size), Vector3(0.0, yaw, 0.0))
			_put(_box(), _structure, at + Vector3.UP * 4.6 * size,
					Vector3(6.0 * size, 1.4 * size, 4.6 * size),
					Vector3(0.0, yaw + 0.2, 0.0))
		"butte":
			for level in 4:
				_put(_box(), _rock, at + Vector3.UP * (1.4 + level * 2.0) * size,
						Vector3((7.0 - level * 1.3) * size, 2.2 * size,
								(5.6 - level * 1.0) * size),
						Vector3(0.0, yaw + level * 0.14, 0.0))
		"hoodoo":
			_put(_cylinder(), _rock, at + Vector3.UP * 2.4 * size,
					Vector3(1.1 * size, 4.8 * size, 1.1 * size))
			_put(_cylinder(), _structure, at + Vector3.UP * 5.0 * size,
					Vector3(2.0 * size, 0.5 * size, 2.0 * size))
		"scree":
			_ring_of(at, size, rng, 7, Vector3(0.9, 0.5, 0.8), _rock)
		"spire":
			_put(_cone(), _structure, at + Vector3.UP * 3.4 * size,
					Vector3(2.2 * size, 7.0 * size, 2.2 * size),
					Vector3(rng.randf_range(-0.1, 0.1), yaw, rng.randf_range(-0.1, 0.1)))
		"disc":
			_put(_cylinder(), _veil, at + Vector3.UP * 0.06,
					Vector3(5.0 * size, 0.12, 5.0 * size))
		"dead_tree":
			_put(_capsule(), _bark, at + Vector3.UP * 1.8, Vector3(0.4, 3.6, 0.4))
			for index in 3:
				var arm := float(index) / 3.0 * TAU
				_put(_capsule(), _bark, at + Vector3(cos(arm) * 0.7, 2.8 + index * 0.4,
						sin(arm) * 0.7), Vector3(0.2, 1.8, 0.2),
						Vector3(sin(arm) * 0.9, arm, -cos(arm) * 0.9))
		"monolith":
			_put(_box(), _structure, at + Vector3.UP * 4.0 * size,
					Vector3(1.6 * size, 8.0 * size, 1.2 * size),
					Vector3(rng.randf_range(-0.08, 0.08), yaw,
							rng.randf_range(-0.08, 0.08)))
		"island":
			var lift := 3.0 + rng.randf() * 6.0
			_put(_box(), _rock, at + Vector3.UP * lift,
					Vector3(4.0 * size, 1.2 * size, 4.0 * size), Vector3(0.0, yaw, 0.0))
			_put(_cone(), _rock, at + Vector3.UP * (lift - 1.8 * size),
					Vector3(3.6 * size, 3.2 * size, 3.6 * size),
					Vector3(PI, yaw, 0.0))
			_put(_cylinder(), _foliage, at + Vector3.UP * (lift + 0.8 * size),
					Vector3(2.4 * size, 0.4, 2.4 * size))
		"mound":
			for index in 3:
				_put(_sphere(), _rock, at + Vector3(rng.randf_range(-1.2, 1.2),
						0.4 + index * 0.3, rng.randf_range(-1.2, 1.2)),
						Vector3.ONE * (1.8 - index * 0.4) * size)
		"crater":
			_put(_torus(), _rock, at + Vector3.UP * 0.2, Vector3(6.0 * size, 1.4, 6.0 * size))
			_put(_cylinder(), _structure, at + Vector3.UP * 0.05,
					Vector3(5.2 * size, 0.1, 5.2 * size))
		"tower":
			for level in 3:
				_put(_box(), _structure, at + Vector3.UP * (1.8 + level * 2.6) * size,
						Vector3((3.4 - level * 0.8) * size, 2.8 * size,
								(3.4 - level * 0.8) * size),
						Vector3(0.0, yaw + level * 0.2, 0.0))
			_put(_cone(), _accent, at + Vector3.UP * 9.4 * size,
					Vector3(3.0 * size, 2.0 * size, 3.0 * size))
		"lantern":
			_put(_box(), _bark, at + Vector3.UP * 1.4, Vector3(0.22, 2.8, 0.22))
			_put(_box(), _accent, at + Vector3.UP * 3.0, Vector3(0.6, 0.6, 0.6),
					Vector3(0.0, yaw, 0.0))
		"pillar":
			_put(_cylinder(), _structure, at + Vector3.UP * 2.4 * size,
					Vector3(1.3 * size, 4.8 * size, 1.3 * size))
			_put(_box(), _structure, at + Vector3.UP * 5.0 * size,
					Vector3(2.0 * size, 0.4 * size, 2.0 * size), Vector3(0.0, yaw, 0.0))
		"windmill":
			_put(_cylinder(), _structure, at + Vector3.UP * 2.6, Vector3(1.8, 5.2, 1.8))
			for blade in 4:
				var spin := float(blade) / 4.0 * TAU
				_put(_quad(), _bark, at + Vector3(cos(spin) * 1.9, 5.4, sin(spin) * 1.9),
						Vector3(0.5, 3.4, 1.0), Vector3(0.0, spin + PI / 2.0, 1.57))
		"terrace":
			for level in 3:
				_put(_box(), _foliage, at + Vector3.UP * (0.5 + level * 0.9),
						Vector3((8.0 - level * 2.0) * size, 0.9,
								(6.0 - level * 1.5) * size), Vector3(0.0, yaw, 0.0))
		"fence":
			for post in 4:
				_put(_box(), _bark, at + Vector3(post * 1.4 - 2.1, 0.6, 0.0),
						Vector3(0.18, 1.2, 0.18))
			_put(_box(), _bark, at + Vector3.UP * 1.0, Vector3(5.6, 0.12, 0.12),
					Vector3(0.0, yaw, 0.0))
			_put(_box(), _bark, at + Vector3.UP * 0.55, Vector3(5.6, 0.12, 0.12),
					Vector3(0.0, yaw, 0.0))
		"chimney":
			_put(_cylinder(), _structure, at + Vector3.UP * 4.0 * size,
					Vector3(1.6 * size, 8.0 * size, 1.6 * size))
			_put(_cylinder(), _veil, at + Vector3.UP * 9.0 * size,
					Vector3(2.6 * size, 3.0 * size, 2.6 * size))
		"gear":
			_put(_torus(), _structure, at + Vector3.UP * 1.6 * size,
					Vector3(4.4 * size, 1.0 * size, 4.4 * size),
					Vector3(1.57, yaw, 0.0))
			for tooth in 8:
				var spin := float(tooth) / 8.0 * TAU
				_put(_box(), _structure, at + Vector3(cos(spin) * 2.2 * size,
						1.6 * size, sin(spin) * 2.2 * size),
						Vector3(0.7 * size, 0.5 * size, 0.7 * size),
						Vector3(0.0, spin, 0.0))
		"channel":
			_put(_box(), _accent, at + Vector3.UP * 0.12,
					Vector3(1.0, 0.2, 14.0 * size), Vector3(0.0, yaw, 0.0))
		"smokestack":
			_put(_cylinder(), _structure, at + Vector3.UP * 5.0 * size,
					Vector3(1.4 * size, 10.0 * size, 1.4 * size))
			_put(_torus(), _rock, at + Vector3.UP * 9.6 * size,
					Vector3(1.9 * size, 0.5 * size, 1.9 * size))
		"pipe":
			_put(_capsule(), _rock, at + Vector3.UP * 2.0,
					Vector3(0.9, 9.0 * size, 0.9), Vector3(1.57, yaw, 1.57))
			for index in 2:
				_put(_torus(), _structure, at + Vector3(0.0, 2.0, (index - 0.5) * 4.0),
						Vector3(1.3, 0.4, 1.3), Vector3(1.57, 0.0, 0.0))
		"gantry":
			for side in [-1.0, 1.0]:
				_put(_box(), _structure, at + Vector3(side * 2.6, 2.4, 0.0),
						Vector3(0.35, 4.8, 0.35))
			_put(_box(), _structure, at + Vector3.UP * 4.9,
					Vector3(5.6, 0.4, 0.5), Vector3(0.0, yaw, 0.0))
		"crystal":
			for shard in 3:
				var tilt := rng.randf_range(-0.4, 0.4)
				_put(_cone(), _veil, at + Vector3(shard * 0.9 - 0.9, 1.6 * size,
						rng.randf_range(-0.6, 0.6)),
						Vector3(1.1 * size, (3.4 + shard) * size, 1.1 * size),
						Vector3(tilt, yaw, tilt))
				_put(_cone(), _accent, at + Vector3(shard * 0.9 - 0.9, 0.9 * size,
						rng.randf_range(-0.6, 0.6)),
						Vector3(0.5 * size, 1.6 * size, 0.5 * size),
						Vector3(tilt, yaw, tilt))
		"pane":
			_put(_quad(), _veil, at + Vector3.UP * 3.2 * size,
					Vector3(3.4 * size, 6.4 * size, 1.0), Vector3(0.0, yaw, 0.0))
		"beam":
			_put(_quad(), _accent, at + Vector3.UP * 6.0 * size,
					Vector3(1.1 * size, 12.0 * size, 1.0), Vector3(0.0, yaw, 0.0))
		"ribbon":
			_put(_quad(), _accent, at + Vector3.UP * 9.0 * size,
					Vector3(16.0 * size, 1.6 * size, 1.0),
					Vector3(0.0, yaw, rng.randf_range(-0.25, 0.25)))
		"coral":
			_put(_cone(), _accent, at + Vector3.UP * 1.2 * size,
					Vector3(3.0 * size, 2.4 * size, 0.7), Vector3(0.0, yaw, 0.0))
			for finger in 3:
				_put(_capsule(), _foliage, at + Vector3(finger * 0.6 - 0.6, 1.4 * size,
						rng.randf_range(-0.4, 0.4)),
						Vector3(0.3, 2.2 * size, 0.3),
						Vector3(rng.randf_range(-0.5, 0.5), yaw, rng.randf_range(-0.5, 0.5)))
		"kelp":
			for strand in 3:
				_put(_capsule(), _foliage, at + Vector3(strand * 0.7 - 0.7,
						2.4 + rng.randf(), rng.randf_range(-0.5, 0.5)),
						Vector3(0.22, 4.8 + rng.randf() * 2.0, 0.22),
						Vector3(rng.randf_range(-0.15, 0.15), 0.0,
								rng.randf_range(-0.15, 0.15)))
		"ring":
			_put(_torus(), _accent, at + Vector3.UP * 0.5,
					Vector3(3.2 * size, 0.6 * size, 3.2 * size),
					Vector3(rng.randf_range(-0.3, 0.3), yaw, 0.4))
		"buoy":
			_put(_sphere(), _accent, at + Vector3.UP * 0.7, Vector3(1.4, 1.4, 1.4))
			_put(_box(), _structure, at + Vector3.UP * 1.8, Vector3(0.2, 1.4, 0.2))
		"pylon":
			for leg in 3:
				var spin := float(leg) / 3.0 * TAU
				_put(_capsule(), _structure, at + Vector3(cos(spin) * 1.4, 2.4,
						sin(spin) * 1.4), Vector3(0.3, 5.4, 0.3),
						Vector3(sin(spin) * 0.35, spin, -cos(spin) * 0.35))
			_put(_box(), _accent, at + Vector3.UP * 5.2, Vector3(2.4, 0.3, 2.4))
		"jetty":
			_put(_box(), _bark, at + Vector3.UP * 0.5,
					Vector3(1.8, 0.3, 12.0 * size), Vector3(0.0, yaw, 0.0))
			for post in 4:
				_put(_box(), _bark, at + Vector3.UP * 0.1 + Vector3(0.9, 0.0,
						(post - 1.5) * 3.2), Vector3(0.24, 1.4, 0.24))
		"breakwater":
			for block in 3:
				_put(_box(), _rock, at + Vector3(block * 2.2 - 2.2, 0.7, 0.0),
						Vector3(2.0, 1.4, 2.0), Vector3(0.0, yaw + block * 0.4, 0.3))
		"shard":
			_put(_box(), _structure, at + Vector3.UP * (2.0 + rng.randf() * 7.0),
					Vector3(0.7 * size, 3.4 * size, 0.9 * size),
					Vector3(rng.randf_range(-0.7, 0.7), yaw, rng.randf_range(-0.7, 0.7)))
		"column":
			_put(_cylinder(), _structure, at + Vector3.UP * 2.0 * size,
					Vector3(1.6 * size, 4.0 * size, 1.6 * size))
			_put(_box(), _structure, at + Vector3.UP * 4.3 * size,
					Vector3(1.9 * size, 0.6 * size, 1.9 * size),
					Vector3(rng.randf_range(-0.2, 0.2), yaw, rng.randf_range(-0.2, 0.2)))
		"rod":
			_put(_cylinder(), _structure, at + Vector3.UP * 4.0, Vector3(0.24, 8.0, 0.24))
			_put(_sphere(), _accent, at + Vector3.UP * 8.2, Vector3(0.7, 0.7, 0.7))
		"windbreak":
			_put(_box(), _structure, at + Vector3.UP * 2.2,
					Vector3(6.0 * size, 4.4, 0.4), Vector3(0.0, yaw, 0.12))
		"cactus":
			# Was missing, so every cactus in the desert and the canyon fell
			# through to the catch-all below and drew a one-metre grey cube — the
			# one prop in the game that looked nothing like its name.
			_put(_cylinder(), _foliage, at + Vector3.UP * 1.5 * size,
					Vector3(0.7 * size, 3.0 * size, 0.7 * size))
			for arm in 2:
				var aside := 1.0 if arm == 0 else -1.0
				var lift := 1.3 + float(arm) * 0.8
				_put(_cylinder(), _foliage, at + Vector3(aside * 0.75 * size,
						lift * size, 0.0), Vector3(0.42 * size, 0.85 * size, 0.42 * size),
						Vector3(0.0, 0.0, aside * 1.5708))
				_put(_cylinder(), _foliage, at + Vector3(aside * 1.05 * size,
						(lift + 0.85) * size, 0.0),
						Vector3(0.42 * size, 1.15 * size, 0.42 * size))
		_:
			# Only reachable if a recipe names a kind with no arm above. A plain
			# rock is the least wrong thing to draw, but it is a bug: every kind in
			# RECIPES needs a case here.
			_put(_box(), _rock, at + Vector3.UP * 0.6, Vector3.ONE * size)


func _tree(at: Vector3, size: float, rng: RandomNumberGenerator, wide: bool) -> void:
	var trunk := (4.0 + rng.randf() * 2.0) * size
	_put(_cylinder(), _bark, at + Vector3.UP * trunk * 0.5,
			Vector3(0.5 * size, trunk, 0.5 * size))
	if wide:
		_put(_cone(), _foliage, at + Vector3.UP * (trunk + 0.9 * size),
				Vector3(5.4 * size, 2.4 * size, 5.4 * size))
		_put(_cone(), _foliage, at + Vector3.UP * (trunk + 2.2 * size),
				Vector3(3.6 * size, 1.8 * size, 3.6 * size))
		# VFX v2: a third, smaller crown so a wide tree stacks into a layered
		# silhouette instead of ending in one blunt cone.
		_put(_cone(), _foliage, at + Vector3.UP * (trunk + 3.3 * size),
				Vector3(2.2 * size, 1.3 * size, 2.2 * size))
	else:
		_put(_sphere(), _foliage, at + Vector3.UP * (trunk + 0.8 * size),
				Vector3(2.8 * size, 2.4 * size, 2.8 * size))
		if rng.randf() < 0.6:
			_put(_sphere(), _foliage, at + Vector3(rng.randf_range(-1.0, 1.0),
					trunk + 1.8 * size, rng.randf_range(-1.0, 1.0)),
					Vector3(1.8 * size, 1.6 * size, 1.8 * size))


func _arch(at: Vector3, size: float, yaw: float) -> void:
	for side in [-1.0, 1.0]:
		_put(_box(), _structure, at + Vector3(side * 2.4 * size, 2.4 * size, 0.0),
				Vector3(0.9 * size, 4.8 * size, 0.9 * size), Vector3(0.0, yaw, 0.0))
	_put(_box(), _structure, at + Vector3.UP * 5.1 * size,
			Vector3(6.0 * size, 0.8 * size, 1.2 * size), Vector3(0.0, yaw, 0.0))
	_put(_box(), _accent, at + Vector3.UP * 5.8 * size,
			Vector3(2.0 * size, 0.25 * size, 0.6 * size), Vector3(0.0, yaw, 0.0))


## A scatter of small props in a rough circle: flowers, scree, rubble.
func _ring_of(at: Vector3, size: float, rng: RandomNumberGenerator, count: int,
		item: Vector3, material: Material) -> void:
	for index in count:
		var angle := float(index) / count * TAU + rng.randf() * 0.4
		var radius := (1.2 + rng.randf() * 1.6) * size
		_put(_box(), material, at + Vector3(cos(angle) * radius, item.y * 0.5,
				sin(angle) * radius), item, Vector3(0.0, angle, 0.0))


# --- Batching ----------------------------------------------------------------


func _put(mesh: Mesh, material: Material, at: Vector3, scale: Vector3,
		rotation_euler := Vector3.ZERO) -> void:
	var key := "%s|%s" % [mesh.get_instance_id(), material.get_instance_id()]
	if not _buckets.has(key):
		_buckets[key] = [mesh, material, []]
	var bucket: Array = _buckets[key]
	var basis := Basis.from_euler(rotation_euler).scaled(scale)
	bucket[2].append(Transform3D(basis, at))
	_instances += 1


## Turns every bucket into one MultiMeshInstance3D. Returns the batch count.
func _flush(node: Node3D) -> int:
	var batches := 0
	for key in _buckets:
		var bucket: Array = _buckets[key]
		var transforms: Array = bucket[2]
		if transforms.is_empty():
			continue
		var multi := MultiMesh.new()
		multi.transform_format = MultiMesh.TRANSFORM_3D
		multi.use_colors = false
		multi.mesh = bucket[0]
		multi.instance_count = transforms.size()
		for index in transforms.size():
			multi.set_instance_transform(index, transforms[index])
		var batch := MultiMeshInstance3D.new()
		batch.multimesh = multi
		batch.material_override = bucket[1]
		batch.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		node.add_child(batch)
		batches += 1
	return batches


# --- Unit meshes -------------------------------------------------------------
#
# Everything is one shared unit shape scaled per instance, so a whole level's
# scenery runs on eight meshes no matter how many props it places.


func _box() -> Mesh:
	return Mats.box_shared(Vector3.ONE)


func _sphere() -> Mesh:
	return Mats.sphere_shared(0.5, 10, 6)


func _cylinder() -> Mesh:
	return Mats.cylinder_shared(0.5, 0.5, 1.0, 8)


func _cone() -> Mesh:
	return Mats.cone_shared(0.5, 1.0, 8)


func _torus() -> Mesh:
	return Mats.torus_shared(0.34, 0.5, 5, 12)


func _quad() -> Mesh:
	return Mats.quad_shared(1.0, 1.0)


func _capsule() -> Mesh:
	return Mats.capsule_shared(0.5, 1.0)
