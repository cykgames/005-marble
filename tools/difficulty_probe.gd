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

##   jump_speed 7.5 -> airtime 0.75 s, apex ~1.4 units at gravity_scale 1.0.

##   max_speed 12.0 -> flat jump reach ~9.0 units at gravity_scale 1.0.

## The budget is SCALED PER LEVEL by def.gravity_scale (R3, user ruling

## 2026-12-13): a fixed 9.0 reach produced permanent false WIDE_GAP flags on

## low-gravity levels (moonwalk scale 0.35 -> real reach ~25.7). Now:

##   reach = max_speed * 2 * jump_speed / (gravity * gravity_scale)

##   apex  = jump_speed^2 / (2 * gravity * gravity_scale)

## jump_speed/max_speed are parsed from player/marble.gd so the probe cannot

## drift from the player physics.

## Flags:

##   UNREACHABLE  - route-aware BFS verdict: the finish platform is not

##                  reachable from start within the gravity-scaled jump

##                  budget. Models: jump reach scaled by the level's

##                  gravity_scale, landing-height airtime, jump-boost pickups

##                  (SUPER_JUMP vy x1.85 -> apex x3.42; DOUBLE_JUMP vy x1.71),

##                  and assist gimmicks (cannon/portal/bounce/mover/bridge/

##                  fan/ramp) near a gap midpoint.

##                  KNOWN LIMITATION -- does NOT model: wind/updraft Fan zones

##                  as a trajectory (a Fan near a gap counts as an assist, but

##                  the lift arc is not simulated), walkable ramps as slopes,

##                  cannon/portal trajectories with specific arcs, or

##                  PLANE/flight power-ups. Levels relying on those read

##                  UNREACHABLE as a false positive (e.g. cannonball,

##                  night_flight). Treat UNREACHABLE as a hint to inspect,

##                  not a verdict.

##   WIDE_GAP_WARN- pairwise gap beyond the conservative WIDE_GAP_LIMIT (6.5)

##                  but within reach: informational only. Pairwise scanning

##                  includes cross-branch pairs the player never jumps

##                  between (lock_and_key: 4/4 old hard flags were such

##                  pairs), so this tier is NOT a fall verdict.

##   TALL_STEP    - step above apex * 0.96 with no ramp/assist (informational).

##   NARROW       - a walkable top smaller than the marble in one axis.

## Exit code 0 = probe ran; flags are evidence, not failures.



const REACH_MARGIN := 0.9

const WIDE_GAP_LIMIT := 6.5

const NARROW_LIMIT := 1.6

const ASSIST_RADIUS := 5.0

const PAIR_SCAN := 10.0

const MARBLE_SRC := "res://player/marble.gd"

## Jump-boost multipliers, applied to jump_speed (vy) then apex/airtime/reach

## recomputed from the scaled vy (physically consistent: apex ~ vy^2).

## SUPER_JUMP multiplies jump_speed by super_jump_scale (game.gd:22 = 1.85)

## -> apex x3.42. DOUBLE_JUMP grants a second mid-air jump -> effective vy

## x1.71 (apex ~x2.9, generous on airtime). R2 review (code_1): the old flat

## 2.2x under-modelled SUPER_JUMP apex and mis-flagged lead_boots UNREACHABLE.

const SUPER_JUMP_VY_MULT := 1.85

const DOUBLE_JUMP_VY_MULT := 1.71

const DEFAULT_GRAVITY_FALLBACK := 20.0

const JUMP_SPEED_FALLBACK := 7.5

const MAX_SPEED_FALLBACK := 12.0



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

	var budget := _jump_budget(def.gravity_scale)

	var start_pos: Vector3 = builder.start_position

	var finish_pos: Vector3 = builder.finish.global_position if builder.finish != null else Vector3.ZERO

	# Jump-boost pickups (DOUBLE_JUMP / SUPER_JUMP) extend the apex; the probe

	# must model them or levels that route through a boost read UNREACHABLE

	# (moonwalk: the high ledge is explicitly "too high for one jump"). Store

	# the kind too: SUPER_JUMP and DOUBLE_JUMP need different vy multipliers.

	var boosts: Array = []

	for pickup in builder.pickups:

		if pickup.kind == PowerUps.Kind.DOUBLE_JUMP or pickup.kind == PowerUps.Kind.SUPER_JUMP:

			boosts.append({"pos": pickup.global_position, "kind": pickup.kind})

	var flags := _analyse(def, platforms, assists, budget, start_pos, finish_pos, boosts)

	print("[PROBE] level=%02d id=%s platforms=%d assists=%d flags=%d gscale=%.2f reach=%.1f" % [

		index, def.id, platforms.size(), assists.size(), flags.size(),

		def.gravity_scale, budget["reach"]])

	for flag in flags:

		print("[PROBE]   %s" % flag)

	_holder.queue_free()

	_holder = null





## Jump budget for one level, scaled by its gravity_scale.

## jump_speed/max_speed are parsed from the player script so this probe can

## never drift from the real physics; gravity comes from project settings.

func _jump_budget(gravity_scale: float) -> Dictionary:

	var g := float(ProjectSettings.get_setting(

		"physics/3d/default_gravity", DEFAULT_GRAVITY_FALLBACK)) * gravity_scale

	var jump_speed := _marble_stat("jump_speed", JUMP_SPEED_FALLBACK)

	var max_speed := _marble_stat("max_speed", MAX_SPEED_FALLBACK)

	var airtime := 2.0 * jump_speed / g

	return {

		"g": g,

		"jump_speed": jump_speed,

		"max_speed": max_speed,

		"reach": max_speed * airtime,

		"apex": jump_speed * jump_speed / (2.0 * g),

	}





func _marble_stat(stat_name: String, fallback: float) -> float:

	var f := FileAccess.open(MARBLE_SRC, FileAccess.READ)

	if f == null:

		return fallback

	var text := f.get_as_text()

	f.close()

	var re := RegEx.new()

	re.compile("@export var %s: float = ([0-9.]+)" % stat_name)

	var m := re.search(text)

	if m == null:

		return fallback

	return float(m.get_string(1))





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





func _shape_local_aabb(shape: Shape3D) -> AABB:

	# Godot 4 Shape3D has no get_aabb(); derive the local box per kind.

	if shape is BoxShape3D:

		var s: Vector3 = (shape as BoxShape3D).size

		return AABB(-s * 0.5, s)

	if shape is CylinderShape3D:

		var cyl := shape as CylinderShape3D

		var r: float = cyl.radius

		var h: float = cyl.height

		return AABB(Vector3(-r, -h * 0.5, -r), Vector3(r * 2.0, h, r * 2.0))

	if shape is SphereShape3D:

		var sr: float = (shape as SphereShape3D).radius

		return AABB(Vector3(-sr, -sr, -sr), Vector3(sr * 2.0, sr * 2.0, sr * 2.0))

	if shape is CapsuleShape3D:

		var cap := shape as CapsuleShape3D

		var cr: float = cap.radius

		var ch: float = cap.height

		return AABB(Vector3(-cr, -ch * 0.5, -cr), Vector3(cr * 2.0, ch, cr * 2.0))

	if shape is ConvexPolygonShape3D:

		var pts: Array = (shape as ConvexPolygonShape3D).points

		if pts.is_empty():

			return AABB()

		var box := AABB(pts[0], Vector3.ZERO)

		for p in pts:

			box = box.merge(AABB(p, Vector3.ZERO))

		return box

	return AABB()





func _world_aabb(shape_node: CollisionShape3D) -> AABB:

	# The shape's own local box, which every shape kind knows: a box is its size

	# centred on the origin, a cylinder is its diameter and height, a capsule

	# includes its caps. Reading the shape rather than casting to BoxShape3D is

	# what lets a turntable deck be measured at all ??the cast returned a zero

	# box for anything that was not a cuboid, which the probe then placed at the

	# world origin as a phantom platform.

	var local: AABB = _shape_local_aabb(shape_node.shape)

	var body := shape_node.get_parent()

	# LevelBuilder.box() sets position/rotation on the CollisionShape3D itself

	# (the node _fill_box returns), not on the parent StaticBody3D -- so the

	# shape node's own transform must be composed in, or every static box is

	# measured at the world origin (R2 review HIGH). Movers/crumbles keep the

	# shape at the body origin, so body.transform * identity is unchanged.

	var xform: Transform3D = body.transform * shape_node.transform

	var parent := body.get_parent()

	while parent != null and parent != _holder:

		xform = parent.transform * xform

		parent = parent.get_parent()

	var aabb := AABB(xform * local.position, Vector3.ZERO)

	var corners: Array[Vector3] = [

		local.position,

		local.position + Vector3(local.size.x, 0, 0),

		local.position + Vector3(0, local.size.y, 0),

		local.position + Vector3(0, 0, local.size.z),

		local.position + Vector3(local.size.x, local.size.y, 0),

		local.position + Vector3(local.size.x, 0, local.size.z),

		local.position + Vector3(0, local.size.y, local.size.z),

		local.position + local.size]

	for corner in corners:

		var world: Vector3 = xform * corner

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

				or node is FloorButton or node is Cannon or node is Fan \

				or node is CurrentJet or node is Turntable:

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





func _analyse(def: LevelDef, platforms: Array, assists: Array,

		budget: Dictionary, start_pos: Vector3, finish_pos: Vector3,

		boosts: Array) -> Array:

	var flags: Array = []

	var apex: float = budget["apex"]

	var step_limit := apex * 0.96

	# Hard verdict: is the finish platform reachable from start within the

	# gravity-scaled jump budget? Route-aware BFS -- kills the cross-branch

	# pairwise noise (lock_and_key: 4/4 old WIDE_GAP flags were cross-branch).

	flags.append_array(_route_check(platforms, assists, budget,

			start_pos, finish_pos, boosts))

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

			var assisted := _assisted_near(midpoint, assists)

			# Informational only: pairwise gaps include cross-branch pairs the

			# player never jumps between. The UNREACHABLE verdict above is the

			# hard signal; these are "needs near-full speed" hints.

			if gap > WIDE_GAP_LIMIT and not assisted:

				flags.append("WIDE_GAP_WARN gap=%.1f reach=%.1f tops=(%.1f,%.1f) at=(%.1f,%.1f)" % [

					gap, budget["reach"], top_a, top_b, midpoint.x, midpoint.z])

			elif gap < 2.5 and step > step_limit and not assisted:

				# Kerbs (0.7) are not meant to be climbed; only real floor

				# slabs (>= 0.9 thick) count as steps.

				if a.size.y >= 0.9 and b.size.y >= 0.9:

					flags.append("TALL_STEP step=%.1f limit=%.1f gap=%.1f at=(%.1f,%.1f)" % [

						step, step_limit, gap, midpoint.x, midpoint.z])

	return flags





func _assisted_near(midpoint: Vector3, assists: Array) -> bool:

	for assist in assists:

		if Vector2(assist.x - midpoint.x, assist.z - midpoint.z).length() < ASSIST_RADIUS:

			return true

	return false





## Route-aware reachability: BFS from the start platform to the finish

## platform over directed jumpable edges. UNREACHABLE = the level forces a

## fall no matter how well it is played (the user's "一定-??-落" complaint).

func _route_check(platforms: Array, assists: Array, budget: Dictionary,

		start_pos: Vector3, finish_pos: Vector3, boosts: Array) -> Array:

	var flags: Array = []

	var n := platforms.size()

	if n < 2:

		return flags

	var start_idx := _platform_under(platforms, start_pos)

	var finish_idx := _platform_under(platforms, finish_pos)

	if start_idx < 0 or finish_idx < 0:

		flags.append("UNREACHABLE marker platform missing start=%d finish=%d" % [

			start_idx, finish_idx])

		return flags

	var adj: Array = []

	adj.resize(n)

	for i in n:

		adj[i] = []

	for i in n:

		for j in n:

			if i != j and _jumpable(platforms[i]["aabb"], platforms[j]["aabb"],

					assists, budget, boosts):

				adj[i].append(j)

	var seen: Array = []

	seen.resize(n)

	for i in n:

		seen[i] = false

	var queue: Array = [start_idx]

	seen[start_idx] = true

	while not queue.is_empty():

		var cur: int = queue.pop_front()

		for nb in adj[cur]:

			if not seen[nb]:

				seen[nb] = true

				queue.append(nb)

	if not seen[finish_idx]:

		flags.append("UNREACHABLE finish not reachable from start (reach=%.1f apex=%.1f)" % [

			budget["reach"], budget["apex"]])

	return flags





## Index of the platform that is the landing surface under [param pos]:

## XZ containment preferred, else the nearest top within 5 units.

func _platform_under(platforms: Array, pos: Vector3) -> int:

	var best := -1

	var best_score := 1e18

	for i in platforms.size():

		var a: AABB = platforms[i]["aabb"]

		var inside := (pos.x >= a.position.x and pos.x <= a.end.x

				and pos.z >= a.position.z and pos.z <= a.end.z)

		var dx := 0.0 if inside else minf(absf(pos.x - a.position.x), absf(pos.x - a.end.x))

		var dz := 0.0 if inside else minf(absf(pos.z - a.position.z), absf(pos.z - a.end.z))

		var xz := dx * dx + dz * dz

		if xz > 25.0:

			continue

		# prefer the highest top at/below the marker (the landing shelf)

		var score := xz * 100.0 - a.end.y

		if score < best_score:

			best_score = score

			best = i

	return best





## Directed: can the marble jump from platform a onto platform b? Reach

## scales with the landing height difference -- jumping down extends airtime,

## jumping up is capped by the apex. An assist near the gap midpoint crosses

## any gap (cannon/portal/bounce/mover/...).

func _jumpable(a: AABB, b: AABB, assists: Array, budget: Dictionary,

		boosts: Array) -> bool:

	var dx := maxf(0.0, maxf(a.position.x - b.end.x, b.position.x - a.end.x))

	var dz := maxf(0.0, maxf(a.position.z - b.end.z, b.position.z - a.end.z))

	var gap := sqrt(dx * dx + dz * dz)

	var step := b.end.y - a.end.y  # >0: b is higher than a

	var midpoint := Vector3(

		(maxf(a.position.x, b.position.x) + minf(a.end.x, b.end.x)) / 2.0,

		0.0,

		(maxf(a.position.z, b.position.z) + minf(a.end.z, b.end.z)) / 2.0)

	# A jump-boost pickup on the departure platform scales the jump. Model it

	# as a jump_speed multiplier on vy, then recompute apex / airtime / reach

	# from the scaled vy so the model is physically consistent (apex ~ vy^2,

	# airtime ~ vy). SUPER_JUMP multiplies jump_speed by super_jump_scale

	# (game.gd:22 = 1.85) -> apex x3.42. DOUBLE_JUMP grants a second mid-air

	# jump -> effective vy x1.71. The old flat 2.2x under-modelled SUPER_JUMP

	# apex and mis-flagged lead_boots UNREACHABLE (R2 review code_1).

	var vy_mult := 1.0

	for boost in boosts:

		var bp: Vector3 = boost["pos"]

		if (bp.x >= a.position.x - 1.5 and bp.x <= a.end.x + 1.5

				and bp.z >= a.position.z - 1.5 and bp.z <= a.end.z + 1.5

				and bp.y >= a.end.y - 0.5 and bp.y <= a.end.y + 3.0):

			vy_mult = SUPER_JUMP_VY_MULT if boost["kind"] == PowerUps.Kind.SUPER_JUMP \

					else DOUBLE_JUMP_VY_MULT

			break

	var g: float = budget["g"]

	var vy: float = budget["jump_speed"] * vy_mult

	var apex: float = vy * vy / (2.0 * g)

	if step > apex:

		return _assisted_near(midpoint, assists)

	var max_speed: float = budget["max_speed"]

	var disc := vy * vy - 2.0 * g * step

	var airtime := (vy + sqrt(maxf(0.0, disc))) / g

	var reach := max_speed * airtime * REACH_MARGIN

	return gap <= reach or _assisted_near(midpoint, assists)