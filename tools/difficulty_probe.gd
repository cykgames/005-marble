extends Node
## Headless difficulty probe for 005-marble (cykgames, 2026-12-12).
##
## Run:
##   godot --headless --path . res://tools/difficulty_probe.tscn
##
## What it does: builds every level through the real LevelBuilder, extracts
## the walkable geometry (world AABBs of every box shape, movers, crumble
## tiles, bridges) and flags spots a player can be forced to fall at:
##
##   WIDE_GAP  - two surfaces closer than 10 units with an XZ gap wider than
##               the jump budget at a sane speed, and no assist (boost pad,
##               bounce pad, cannon, portal, conveyor, mover, crumble,
##               bridge, ramp) near the gap.
##   TALL_STEP - a step up taller than the jump apex with no ramp/assist.
##   NARROW    - a walkable top smaller than the marble in one axis.
##
## Jump budget facts (player/marble.gd + project gravity 20):
##   jump_speed 7.5 -> airtime 0.75 s, apex ~1.4 units.
##   max_speed 12.0 -> flat jump reach ~9.0 units; at a sane 8 m/s ~6.0.
##   WIDE_GAP_LIMIT 6.5 is deliberately conservative: it flags gaps that need
##   near-full speed. Gaps up to the ~9.0 reach are still jumpable; only a gap
##   beyond the reach (with no bridge/ramp assist) is truly impossible. Re-run
##   this probe whenever max_speed changes -- the limit does NOT auto-track it.
##
## Exit code 0 = probe ran; flags are evidence, not failures.

const WIDE_GAP_LIMIT := 6.5
const TALL_STEP_LIMIT := 1.35
const NARROW_LIMIT := 1.6
const ASSIST_RADIUS := 5.0
const PAIR_SCAN := 10.0

var _holder: Node3D


func _ready() -> void:
	GameState.persist = false
	for index in LevelCatalog.count():
		_probe_level(index)
	print("[PROBE] DONE levels=%d" % LevelCatalog.count())
	get_tree().quit(0)


func _probe_level(index: int) -> void:
	var def: LevelDef = LevelCatalog.at(index)
	_holder = Node3D.new()
	add_child(_holder)
	var builder := LevelBuilder.new(_holder, def.biome)
	def.build(builder)
	var platforms := _collect_platforms(builder)
	var assists := _collect_assists(builder)
	var flags := _analyse(def, platforms, assists)
	print("[PROBE] level=%02d id=%s platforms=%d assists=%d flags=%d" % [
		index, def.id, platforms.size(), assists.size(), flags.size()])
	for flag in flags:
		print("[PROBE]   %s" % flag)
	_holder.queue_free()
	_holder = null


## World AABBs of every static box, plus movers, crumble tiles and bridges.
func _collect_platforms(builder: LevelBuilder) -> Array:
	var out: Array = []
	var statics := _find_static_body(builder)
	if statics != null:
		for child in statics.get_children():
			var shape_node := child as CollisionShape3D
			if shape_node == null or shape_node.shape == null:
				continue
			var aabb := _world_aabb(shape_node)
			if aabb.size.y <= 0.0:
				continue
			out.append({"aabb": aabb, "kind": "static"})
	for node in _walk_nodes(builder.root):
		var kind := _moving_kind(node)
		if kind == "":
			continue
		for child in node.get_children():
			var shape_node := child as CollisionShape3D
			if shape_node == null or shape_node.shape == null:
				continue
			out.append({"aabb": _world_aabb(shape_node), "kind": kind})
			break
	return out


func _find_static_body(builder: LevelBuilder) -> StaticBody3D:
	# LevelBuilder keeps every fixed box on one private StaticBody3D.
	for child in builder.root.get_children():
		if child is StaticBody3D:
			return child
	return null


func _moving_kind(node: Node) -> String:
	if node is Mover:
		return "mover"
	if node is CrumbleTile:
		return "crumble"
	if node is Bridge:
		return "bridge"
	return ""


func _world_aabb(shape_node: CollisionShape3D) -> AABB:
	var box := shape_node.shape as BoxShape3D
	if box == null:
		return AABB(Vector3.ZERO, Vector3.ZERO)
	var local_size: Vector3 = box.size
	var body := shape_node.get_parent()
	var xform: Transform3D = body.transform
	var parent := body.get_parent()
	while parent != null and parent != _holder:
		xform = parent.transform * xform
		parent = parent.get_parent()
	var aabb := AABB(xform * (Vector3.ZERO - local_size / 2.0), Vector3.ZERO)
	var corners: Array[Vector3] = [
		Vector3.ZERO, Vector3(local_size.x, 0, 0),
		Vector3(0, local_size.y, 0), Vector3(0, 0, local_size.z),
		Vector3(local_size.x, local_size.y, 0), Vector3(local_size.x, 0, local_size.z),
		Vector3(0, local_size.y, local_size.z), local_size]
	for corner in corners:
		var world: Vector3 = xform * (Vector3.ZERO - local_size / 2.0 + corner)
		aabb = aabb.merge(AABB(world, Vector3.ZERO))
	return aabb


## Positions of everything that can cross a gap the marble cannot jump.
func _collect_assists(builder: LevelBuilder) -> Array:
	var out: Array = []
	for cannon in builder.cannons:
		out.append(cannon.global_position)
	for portal in builder.portals:
		out.append(portal.global_position)
	for node in _walk_nodes(builder.root):
		if node is BoostPad or node is BouncePad or node is Conveyor \
				or node is Mover or node is CrumbleTile or node is Bridge \
				or node is FloorButton or node is Cannon:
			out.append(node.global_position)
		# Ramps are steep static boxes; a ramp near a gap is an assist.
		if node is CollisionShape3D and (node as CollisionShape3D).shape is BoxShape3D:
			if absf(node.transform.basis.y.dot(Vector3.UP)) < 0.985:
				out.append(node.global_position)
	return out


func _walk_nodes(node: Node) -> Array:
	var out: Array = []
	for child in node.get_children():
		out.append(child)
		out.append_array(_walk_nodes(child))
	return out


func _analyse(def: LevelDef, platforms: Array, assists: Array) -> Array:
	var flags: Array = []
	for i in platforms.size():
		var a: AABB = platforms[i]["aabb"]
		# Narrow walkable tops: floor slabs are 1.0 thick; kerbs (0.7),
		# movers/crumbles (0.5) and secret ledges (0.5) are excluded on
		# purpose -- kerbs are meant to be thin, the others are optional.
		var top_size := Vector2(a.size.x, a.size.z)
		if a.size.y >= 0.9 and minf(top_size.x, top_size.y) < NARROW_LIMIT:
			flags.append("NARROW top=(%.1f,%.1f,%.1f) size=(%.1f,%.1f)" % [
				a.position.x + a.size.x / 2.0, a.end.y,
				a.position.z + a.size.z / 2.0, top_size.x, top_size.y])
		for j in range(i + 1, platforms.size()):
			var b: AABB = platforms[j]["aabb"]
			var dx := maxf(0.0, maxf(a.position.x - b.end.x, b.position.x - a.end.x))
			var dz := maxf(0.0, maxf(a.position.z - b.end.z, b.position.z - a.end.z))
			var gap := sqrt(dx * dx + dz * dz)
			if gap > PAIR_SCAN:
				continue
			var top_a := a.end.y
			var top_b := b.end.y
			var step := absf(top_a - top_b)
			var midpoint := Vector3(
				(maxf(a.position.x, b.position.x) + minf(a.end.x, b.end.x)) / 2.0,
				maxf(top_a, top_b),
				(maxf(a.position.z, b.position.z) + minf(a.end.z, b.end.z)) / 2.0)
			var assisted := false
			for assist in assists:
				if Vector2(assist.x - midpoint.x, assist.z - midpoint.z).length() < ASSIST_RADIUS:
					assisted = true
					break
			if gap > WIDE_GAP_LIMIT and not assisted:
				flags.append("WIDE_GAP gap=%.1f tops=(%.1f,%.1f) at=(%.1f,%.1f)" % [
					gap, top_a, top_b, midpoint.x, midpoint.z])
			elif gap < 2.5 and step > TALL_STEP_LIMIT and not assisted:
				# Kerbs (0.7) are not meant to be climbed; only real floor
				# slabs (>= 0.9 thick) count as steps.
				if a.size.y >= 0.9 and b.size.y >= 0.9:
					flags.append("TALL_STEP step=%.1f gap=%.1f at=(%.1f,%.1f)" % [
						step, gap, midpoint.x, midpoint.z])
	return flags