class_name FxPool
extends Node3D
## Every one-shot effect in a level, built once at load and reused for ever.
##
## A marble collects a gem every second or two, lands every few seconds and
## bumps into things. Each of those used to be a moment worth of visual noise
## with a cost attached: either a node built and freed on the spot, or an
## emitter that cut itself short when the next pickup arrived before the last
## burst had finished. Both are avoidable.
##
## This node pre-builds a fixed set of effect slots at [method _ready] — three
## kinds, four slots each — and hands them out round-robin. Firing an effect
## writes a position, a colour and a clock into a slot that already exists, so a
## run allocates nothing after the level has loaded. [method particle_budget]
## reports what all of it costs at once, which is the number the mobile budget
## is checked against.
##
## Nothing here tweens. A [Tween] is an object, and a ring that fires twice a
## second would be an object twice a second; the rings and puffs are advanced by
## hand in [method _process] against a clock, which costs a subtraction.

## Effect slots per kind. Four is enough that two pickups a second apart never
## cut each other off, and small enough that the whole pool is a rounding error.
const SLOTS := 4
## Particles per spray slot, per puff slot, per ring slot.
const SPRAY_AMOUNT := 12
const PUFF_AMOUNT := 8
const SPARK_AMOUNT := 10

const GlowFx = preload("res://fx/glow_fx.gd")

## Seconds a ring takes to open and vanish, and how wide it gets.
const RING_LIFE := 0.45
const RING_REACH := 3.4
## Seconds a puff takes to drift apart.
const PUFF_LIFE := 0.7

var _sprays: Array[CPUParticles3D] = []
var _puffs: Array[CPUParticles3D] = []
var _sparks: Array[CPUParticles3D] = []
var _rings: Array[MeshInstance3D] = []
var _ring_materials: Array[StandardMaterial3D] = []
var _ring_clock: Array[float] = []
var _ring_scale: Array[float] = []
var _next_spray := 0
var _next_puff := 0
var _next_spark := 0
var _next_ring := 0
var _budget := 0


func _ready() -> void:
	# VFX: every kind draws a soft round glow sprite instead of a hard cube.
	# The sprite is transparent at its rim, so each kind's scale is raised to
	# keep the visual weight of the box it replaces; the per-fire colour rides
	# in through vertex colour on one shared material per blend mode.
	var glow_mat := _tinted(GlowFx.particle3d_mat(Color.WHITE))
	var dust_mat := _tinted(GlowFx.dust3d_mat(Color.WHITE))
	var spray_mesh := GlowFx.quad_mesh()
	for _index in SLOTS:
		_sprays.append(_make_emitter(spray_mesh, glow_mat, SPRAY_AMOUNT, 0.5,
				Vector3.UP, 62.0, 3.0, 6.0, Vector3(0.0, -13.0, 0.0),
				0.28, 0.5))
	# A puff goes the other way from a spray: slow, buoyant, and it hangs.
	# Dust, not glow: a landing cloud is matter, not light.
	var puff_mesh := GlowFx.quad_mesh()
	for _index in SLOTS:
		_puffs.append(_make_emitter(puff_mesh, dust_mat, PUFF_AMOUNT, PUFF_LIFE,
				Vector3.UP, 180.0, 0.6, 1.6, Vector3(0.0, 0.8, 0.0),
				0.5, 0.9))
	# Sparks are the trail: fired along the marble's own direction of travel.
	var spark_mesh := GlowFx.quad_mesh()
	for _index in SLOTS:
		_sparks.append(_make_emitter(spark_mesh, glow_mat, SPARK_AMOUNT, 0.3,
				Vector3.UP, 18.0, 2.0, 4.5, Vector3(0.0, -4.0, 0.0),
				0.14, 0.26))
	var ring_mesh := Mats.torus_shared(0.78, 1.0, 4, 24)
	for _index in SLOTS:
		var ring := Mats.mesh(ring_mesh, null)
		var material := StandardMaterial3D.new()
		material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		material.albedo_color = Color(1, 1, 1, 0.0)
		ring.material_override = material
		ring.visible = false
		ring.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(ring)
		_rings.append(ring)
		_ring_materials.append(material)
		_ring_clock.append(RING_LIFE)
		_ring_scale.append(1.0)
	_budget = (SPRAY_AMOUNT + PUFF_AMOUNT + SPARK_AMOUNT) * SLOTS


## Everything the pool can have alive at once, in particles. The number the
## mobile budget is measured against.
##
## Counted from the three kinds' own ceilings, so it can be checked against the
## emitters that were actually built. The rings are not in it: they are four
## torus meshes, not particles, and counting them here is how the total came to
## disagree with what the pool emitted.
func particle_budget() -> int:
	return _budget


## An expanding ring on the ground plane at [param at]. The collect feedback:
## it says "here, exactly" where a spray only says "something happened".
func ring(at: Vector3, color: Color, spread: float = 1.0) -> void:
	if _rings.is_empty():
		return
	var index := _next_ring
	_next_ring = (_next_ring + 1) % _rings.size()
	_rings[index].global_position = at + Vector3.UP * 0.06
	_rings[index].rotation = Vector3(1.5708, 0.0, 0.0)
	_rings[index].visible = true
	_ring_materials[index].albedo_color = Color(color, 0.85)
	_ring_clock[index] = 0.0
	_ring_scale[index] = maxf(0.3, spread)


## A short, hard spray: a gem taken, a diamond taken, a bumper hit.
func spray(at: Vector3, color: Color, power: float = 1.0) -> void:
	_fire(_sprays, _next_spray, at, color, power, SPRAY_AMOUNT)
	_next_spray = (_next_spray + 1) % _sprays.size()


## A slow cloud: a landing, a splash, something heavy settling.
func puff(at: Vector3, color: Color) -> void:
	_fire(_puffs, _next_puff, at, color, 1.0, PUFF_AMOUNT)
	_next_puff = (_next_puff + 1) % _puffs.size()


## A short streak along [param direction]: the marble's trail while it runs.
func spark(at: Vector3, color: Color, direction: Vector3) -> void:
	if _sparks.is_empty():
		return
	var index := _next_spark
	_next_spark = (_next_spark + 1) % _sparks.size()
	var emitter := _sparks[index]
	emitter.global_position = at
	emitter.color = color
	if direction.length_squared() > 0.0001:
		emitter.global_basis = Basis.looking_at(direction.normalized(), Vector3.UP)
	emitter.restart()


func _process(delta: float) -> void:
	for index in _rings.size():
		if _ring_clock[index] >= RING_LIFE:
			continue
		_ring_clock[index] += delta
		var along := clampf(_ring_clock[index] / RING_LIFE, 0.0, 1.0)
		var open := 0.35 + ease_out_cubic(along) * RING_REACH * _ring_scale[index]
		_rings[index].scale = Vector3(open, open, open)
		var fade := 1.0 - along
		_ring_materials[index].albedo_color.a = fade * fade * 0.85
		if along >= 1.0:
			_rings[index].visible = false


## Fires slot [param index] of [param emitters]. [param ceiling] is that kind's
## own particle count: the burst is scaled by [param power] against the ceiling
## it belongs to. It used to be scaled against the spray's, for every kind, so a
## puff asked for twelve particles from a slot budgeted for eight and the pool's
## reported budget was a number nothing in the pool agreed with.
func _fire(emitters: Array[CPUParticles3D], index: int, at: Vector3,
		color: Color, power: float, ceiling: int) -> void:
	if emitters.is_empty():
		return
	var emitter := emitters[index]
	emitter.global_position = at
	emitter.color = color
	emitter.amount = clampi(int(round(float(ceiling) * power)), 2, ceiling)
	emitter.restart()


func _make_emitter(mesh: Mesh, material: Material, amount: int, life: float,
		direction: Vector3, spread: float, slow: float, fast: float,
		gravity: Vector3, scale_min: float, scale_max: float) -> CPUParticles3D:
	var particles := CPUParticles3D.new()
	particles.emitting = false
	particles.one_shot = true
	particles.explosiveness = 1.0
	particles.amount = amount
	particles.lifetime = life
	particles.mesh = mesh
	particles.material_override = material
	particles.direction = direction
	particles.spread = spread
	particles.initial_velocity_min = slow
	particles.initial_velocity_max = fast
	particles.gravity = gravity
	particles.scale_amount_min = scale_min
	particles.scale_amount_max = scale_max
	var shrink := Curve.new()
	shrink.add_point(Vector2(0.0, 1.0))
	shrink.add_point(Vector2(1.0, 0.0))
	particles.scale_amount_curve = shrink
	add_child(particles)
	return particles


## The shared glow/dust materials take their tint from the emitter's own
## colour, so they must read vertex colour as albedo.
func _tinted(material: StandardMaterial3D) -> StandardMaterial3D:
	material.vertex_color_use_as_albedo = true
	return material


static func ease_out_cubic(t: float) -> float:
	var inverted := 1.0 - t
	return 1.0 - inverted * inverted * inverted
