class_name WaterZone
extends Area3D
## A body of water. Inside it the marble sinks slowly, loses speed, and swims
## upward with the jump key.

const COLOR := Color(0.2, 0.55, 0.95)
const SURFACE_SHADER := preload("res://world/water.gdshader")
const SURFACE_DROP := 0.08
const SURFACE_INSET := 0.04
## Splash droplets when the marble breaks the surface. One-shot, low count.
const SPLASH_AMOUNT := 24


var _splash: CPUParticles3D = null


func _init(size := Vector3(8.0, 4.0, 8.0)) -> void:
	collision_layer = 0
	collision_mask = 2
	var shape := BoxShape3D.new()
	shape.size = size
	add_child(Mats.collider(shape))

	# Only the surface is drawn, a touch below the rim and a touch inside the
	# walls, so it never shares a plane with the floor around the pool.
	var sheet := PlaneMesh.new()
	var sheet_size := Vector2(size.x - SURFACE_INSET, size.z - SURFACE_INSET)
	sheet.size = sheet_size
	var material := ShaderMaterial.new()
	material.shader = SURFACE_SHADER
	# The shader works in 0..1 across the pool but its foam band is a width in
	# metres, so the pool has to say how big it is. Without this a 4 m pond and a
	# 20 m lake got the same percentage of foam and only one of them looked
	# like a shoreline.
	material.set_shader_parameter(&"sheet_size", sheet_size)
	var surface := Mats.mesh(sheet, material, Vector3.UP * (size.y / 2.0 - SURFACE_DROP))
	surface.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(surface)
	_build_splash(size)
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)


## A one-shot ring of droplets at the water's surface, fired when a body
## breaks in. Visual only: no collision, and the burst is reused, so a level
## with several pools never allocates particles mid-run.
func _build_splash(size: Vector3) -> void:
	_splash = CPUParticles3D.new()
	_splash.one_shot = true
	_splash.emitting = false
	_splash.amount = SPLASH_AMOUNT
	_splash.lifetime = 0.6
	_splash.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	_splash.emission_sphere_radius = minf(size.x, size.z) * 0.25
	_splash.direction = Vector3.UP
	_splash.spread = 35.0
	_splash.gravity = Vector3(0.0, -14.0, 0.0)
	_splash.initial_velocity_min = 2.5
	_splash.initial_velocity_max = 5.0
	_splash.scale_amount_min = 0.5
	_splash.scale_amount_max = 1.1
	var drop := QuadMesh.new()
	drop.size = Vector2(0.12, 0.12)
	_splash.mesh = drop
	_splash.material_override = Mats.ghost(COLOR.lightened(0.45), 0.5)
	_splash.position = Vector3.UP * (size.y / 2.0 - SURFACE_DROP)
	add_child(_splash)


func _on_body_entered(body: Node3D) -> void:
	var marble := body as Marble
	if marble == null:
		return
	marble.enter_water()
	Audio.play(&"land", -4.0, 0.1, 0.6)
	if _splash != null:
		_splash.restart()


func _on_body_exited(body: Node3D) -> void:
	var marble := body as Marble
	if marble != null:
		marble.exit_water()
