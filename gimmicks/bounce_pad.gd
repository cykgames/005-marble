class_name BouncePad
extends Area3D
## A spring that throws the marble straight up.

var speed: float = 14.0

var _cap: MeshInstance3D


func _init(launch_speed: float = 14.0) -> void:
	speed = launch_speed
	collision_layer = 0
	collision_mask = 2
	var shape := CylinderShape3D.new()
	shape.radius = 1.1
	shape.height = 0.9
	add_child(Mats.collider(shape, Vector3.UP * 0.45))

	add_child(Mats.mesh(Mats.cylinder_shared(1.25, 1.25, 0.1, 18),
			Mats.solid_shared(Color(0.1, 0.1, 0.16), 0.4), Vector3.UP * 0.05))
	# The squash tween moves the cap node, not its material, so the cap's glow
	# can be shared with every other bounce pad in the game.
	_cap = Mats.mesh(Mats.cylinder_shared(0.95, 1.1, 0.22, 18),
			Mats.glow_shared(Color(1.0, 0.45, 0.75), 1.2), Vector3.UP * 0.2)
	add_child(_cap)
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node3D) -> void:
	var marble := body as Marble
	if marble == null:
		return
	marble.launch(speed)
	Audio.play(&"bounce", -3.0, 0.05)
	var tween := create_tween()
	tween.tween_property(_cap, ^"position:y", 0.5, 0.06)
	tween.tween_property(_cap, ^"position:y", 0.2, 0.3) \
		.set_trans(Tween.TRANS_ELASTIC).set_ease(Tween.EASE_OUT)
