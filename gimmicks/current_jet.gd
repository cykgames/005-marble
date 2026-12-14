class_name CurrentJet
extends Area3D
## A stream of moving air or water that shoves the marble along its own axis.
##
## A [Fan] pushes straight up and is meant to hold a marble in the air. This
## pushes sideways, along the ground, and it is meant to be rolled through: it
## gives back the speed a gap took, so a jump that would otherwise land short
## arrives with room to spare. That makes it an aid, and the difficulty probe
## counts it as one.
##
## The push fades along the stream's length and is strongest at the nozzle, so
## entering the jet early buys more ground than clipping its far end. The
## marble is only ever accelerated toward the jet's own speed, never past it, so
## a jet can never throw the marble somewhere the level did not already allow.

## Speed a marble at rest is carried up to, along the stream.
var speed: float = 9.0
## How hard the stream pulls, as an acceleration at the nozzle.
var pull: float = 14.0
## Width of the stream, and how far it reaches.
var width := 3.0
var length := 8.0

var _streaks: CPUParticles3D


## The stream runs along the node's own forward (-Z) axis; [param direction]
## only decides which way the node is turned.
func _init(stream_width: float = 3.0, stream_length: float = 8.0,
		carry_speed: float = 9.0) -> void:
	width = stream_width
	length = stream_length
	speed = carry_speed
	collision_layer = 0
	collision_mask = 2
	var shape := BoxShape3D.new()
	shape.size = Vector3(width, width, length)
	add_child(Mats.collider(shape, Vector3(0.0, 0.0, -length / 2.0)))

	# The nozzle: a wide mouth narrowing to the stream, with a lit lip so the
	# line the air takes is obvious before you are in it.
	var collar := Mats.mesh(Mats.cylinder_shared(width * 0.62, width * 0.75, 0.7, 16),
			Mats.solid_shared(Color(0.18, 0.2, 0.26), 0.45, 0.5))
	collar.rotation.x = 1.5708
	add_child(collar)
	var lip := Mats.mesh(Mats.torus_shared(width * 0.5, width * 0.64, 4, 16),
			Mats.glow_shared(Color(0.5, 0.9, 1.0), 1.2))
	lip.position = Vector3(0.0, 0.0, -0.38)
	add_child(lip)
	var housing := Mats.mesh(Mats.box_shared(Vector3(width * 1.3, width * 1.1, 0.6)),
			Mats.solid_shared(Color(0.12, 0.13, 0.17), 0.6, 0.4))
	housing.position = Vector3(0.0, 0.0, 0.4)
	add_child(housing)

	# The stream itself: a translucent tube with no caps, so looking into it
	# from the mouth does not show a wall of colour.
	var tube := Mats.cylinder_shared(width * 0.46, width * 0.58, length, 14, false)
	var flow := Mats.mesh(tube, Mats.ghost_shared(Color(0.62, 0.9, 1.0), 0.09),
			Vector3(0.0, 0.0, -length / 2.0))
	flow.rotation.x = 1.5708
	flow.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(flow)

	_streaks = CPUParticles3D.new()
	_streaks.amount = 14
	_streaks.lifetime = length / maxf(speed, 1.0)
	_streaks.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	_streaks.emission_sphere_radius = width * 0.4
	_streaks.direction = Vector3(0.0, 0.0, -1.0)
	_streaks.spread = 6.0
	_streaks.gravity = Vector3.ZERO
	_streaks.initial_velocity_min = speed * 0.9
	_streaks.initial_velocity_max = speed * 1.1
	_streaks.mesh = Mats.box_shared(Vector3(0.04, 0.04, 0.6))
	_streaks.material_override = Mats.ghost_shared(Color(0.85, 0.97, 1.0), 0.2)
	_streaks.position = Vector3(0.0, 0.0, -0.4)
	add_child(_streaks)


func _physics_process(_delta: float) -> void:
	var along := -global_basis.z
	for body in get_overlapping_bodies():
		var marble := body as Marble
		if marble == null:
			continue
		# How far down the stream this marble is, 0 at the nozzle and 1 at the
		# far end. The push is strongest where the air is fastest.
		var down := marble.global_position.distance_to(global_position) / maxf(length, 0.1)
		var reach := clampf(1.0 - down, 0.25, 1.0)
		var short := speed - marble.linear_velocity.dot(along)
		if short > 0.0:
			marble.apply_central_force(along * marble.mass * pull * reach
					* minf(1.0, short / 2.0))
