class_name Turntable
extends Mover
## A disc that turns under the marble.
##
## Two things happen on a turntable and they are handled by two different parts
## of this node. The disc itself is a body, so the marble can stand on it, and
## because it inherits [Mover] it can also glide from place to place while it
## spins — a ferry that rotates as it crosses. The turning is carried into the
## marble by a thin area lying on the deck: a static body cannot rub friction on
## anything, so the spin has to be applied as a force, exactly the way a
## [Conveyor] applies its belt speed.
##
## The deck is painted with spokes and a rim for the same reason a wheel has a
## hubcap: a perfectly plain disc looks stationary at every angle, and a gimmick
## a player cannot see working is a gimmick they cannot plan around.

## How fast the deck slides a marble along, as an acceleration.
const GRIP := 11.0

## Angular speed of the deck, radians per second. Positive turns
## counter-clockwise seen from above.
var spin_rate := 0.9
## Radius of the deck. The carry area and the marble's own bookkeeping use it.
var radius := 3.0

var _angle := 0.0
var _riding := {}


func _init(disc_radius: float = 3.0, rate: float = 0.9) -> void:
	radius = disc_radius
	spin_rate = rate
	var grip := PhysicsMaterial.new()
	grip.friction = 1.0
	physics_material_override = grip

	var deck := CylinderShape3D.new()
	deck.radius = radius
	deck.height = 0.5
	add_child(Mats.collider(deck))

	# The deck's visible plate, the rim and the spokes all sit on top of the
	# collision cylinder, whose crown is +0.25. They used to be hung at -0.25 and
	# +0.02, which put the whole visible disc a quarter of a unit below the
	# surface the marble actually walks on: every turntable in the game had a
	# marble hovering above a disc that appeared to be on the floor.
	var plate := Mats.mesh(Mats.cylinder_shared(radius, radius, 0.5, 28),
			Mats.solid_shared(Color(0.24, 0.26, 0.32), 0.55, 0.35))
	plate.position = Vector3.UP * 0.0
	add_child(plate)

	# The rim is what tells you the disc is moving at all: a plain grey cylinder
	# looks identical at every angle.
	var rim := Mats.mesh(Mats.torus_shared(radius * 0.9, radius, 4, 28),
			Mats.glow_shared(Color(0.55, 0.85, 1.0), 0.9))
	rim.rotation.x = 1.5708
	rim.position = Vector3.UP * 0.27
	add_child(rim)

	var spoke_material := Mats.glow_shared(Color(0.85, 0.95, 1.0), 0.55)
	for index in 4:
		var spoke := Mats.mesh(Mats.box_shared(Vector3(radius * 1.7, 0.06, 0.28)),
				spoke_material)
		spoke.rotation.y = float(index) / 4.0 * PI
		spoke.position = Vector3.UP * 0.27
		add_child(spoke)
	var hub := Mats.mesh(Mats.cylinder_shared(radius * 0.18, radius * 0.22, 0.24, 12),
			Mats.solid_shared(Color(0.12, 0.13, 0.17), 0.4, 0.6))
	hub.position = Vector3.UP * 0.37
	add_child(hub)

	# The carry area sits just above the deck and reaches almost to the rim. It
	# is a child of the disc, so it turns with it and its shape never has to be
	# rebuilt.
	var carry := Area3D.new()
	carry.name = "Carry"
	carry.collision_layer = 0
	carry.collision_mask = 2
	var pad := CylinderShape3D.new()
	pad.radius = radius * 0.96
	pad.height = 0.7
	carry.add_child(Mats.collider(pad, Vector3.UP * 0.2))
	add_child(carry)
	carry.body_entered.connect(_on_carry)
	carry.body_exited.connect(_on_release)


## The speed a point on the deck is moving at: the ride the platform itself is
## on, plus the spin, which is zero at the hub, fastest at the rim, and always at
## right angles to the radius. The travel term matters as soon as a turntable
## ferries — a marble carried along by the deck and spun by it at the same time
## is moving at both, and pulling only the spin out of its velocity left the
## marble sliding across a ferry it was standing still on.
func surface_velocity(at: Vector3) -> Vector3:
	var offset := at - global_position
	return velocity + Vector3(-offset.z, 0.0, offset.x) * spin_rate


## Drags a marble on the deck up to the speed of the deck under it, and no
## faster. Same contract as a conveyor belt: rolling with the spin is fast,
## standing still is a ride, and rolling against it is slow going rather than
## impossible.
##
## Runs in the physics step, like the disc's own motion and like every other
## gimmick that pushes the marble. Under the engine's default 1/12 s physics tick
## a per-frame carry force was applied at whatever the display was managing —
## 120 Hz on a desktop, 60 on a phone — so the same deck pulled three times as
## hard on one device as on another.
func _physics_process(delta: float) -> void:
	super(delta)
	_angle = fposmod(_angle + spin_rate * delta, TAU)
	rotation.y = _angle
	if _riding.is_empty():
		return
	for key in _riding.keys():
		var marble := _riding[key] as Marble
		if marble == null or not is_instance_valid(marble) or not marble.grounded:
			_riding.erase(key)
			continue
		var wanted := surface_velocity(marble.global_position)
		var short := wanted - marble.linear_velocity
		short.y = 0.0
		if short.length_squared() > 0.01:
			marble.apply_central_force(short.normalized() * marble.mass
					* GRIP * minf(1.0, short.length() / 2.0))


func _on_carry(node: Node3D) -> void:
	_riding[node.get_instance_id()] = node


func _on_release(node: Node3D) -> void:
	_riding.erase(node.get_instance_id())
