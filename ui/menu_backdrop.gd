class_name MenuBackdrop
extends Node3D
## A real level, slowly orbited, behind a menu.
##
## The menus are 2D, and a Node3D under them renders behind the interface for
## free. Showing an actual course instead of a gradient means the first thing
## the player sees is the game.
##
## B2-R: the frontier level is usually a GENERATED chapter, and compiling its
## 36 scripts plus building its geometry took ~0.9 s desktop / 3-5 s mobile
## BEFORE the first frame when this ran synchronously in _ready(). The build
## is now deferred PAST the first frame with `await get_tree().process_frame`
## (call_deferred is NOT enough: it drains in the first iteration's idle flush
## BEFORE the first draw). It then compiles ONLY the frontier level's own
## script -- never the whole 48-script chapter via LevelCatalog.at() -- so the
## deferred build is a single script compile plus the geometry build, spread
## over two frames. The menu's first frame draws with the gradient sky only,
## for every save state.

const ENVIRONMENT := preload("res://resources/environments/day_sky.tres")

## Which level to show. Negative picks the furthest one the player has reached.
@export var level_index: int = -1
## Radians per second.
@export var orbit_speed: float = 0.12

var _camera := Camera3D.new()
var _center := Vector3.ZERO
var _radius: float = 30.0
var _angle: float = 0.6
## True once the level geometry is in the tree (probe/tests read this).
var built: bool = false


func _ready() -> void:
	_build_after_first_frame()


## Waits for a REAL frame to finish drawing, then builds. The first await
## resumes at the start of the second frame, i.e. after the first draw, so the
## menu is on screen before any generated script is compiled.
func _build_after_first_frame() -> void:
	await get_tree().process_frame
	if not is_inside_tree():
		return
	var index := level_index if level_index >= 0 else GameState.next_unbeaten()
	var level: LevelDef = await _load_frontier_def(index)
	if level == null:
		return
	# Yield one frame between the (single) script fetch and the geometry build,
	# so neither lands in the same frame as other startup work.
	await get_tree().process_frame
	if not is_inside_tree():
		return
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50.0, 35.0, 0.0)
	sun.light_energy = 0.85
	sun.shadow_enabled = true
	add_child(sun)
	var environment: Environment = ENVIRONMENT.duplicate(true)
	level.biome.apply(environment, sun)
	var world := WorldEnvironment.new()
	world.environment = environment
	add_child(world)

	var root := Node3D.new()
	add_child(root)
	var builder := LevelBuilder.new(root, level.biome)
	level.build(builder)
	_center = builder.bounds.get_center()
	_radius = maxf(builder.bounds.size.x, builder.bounds.size.z) * 0.55 + 14.0
	_camera.fov = 55.0
	_camera.far = 600.0
	add_child(_camera)
	_place()
	built = true


## The LevelDef to orbit. Hand-written defs are preloaded (free); a generated
## frontier is compiled ON A WORKER THREAD via ResourceLoader threaded loading
## (the main thread only polls status, ~0 ms/frame), and only that one script
## file -- never the whole 48-script chapter via LevelCatalog.at(). Returns
## null if the node left the tree while waiting.
func _load_frontier_def(index: int) -> LevelDef:
	if index < LevelCatalog.SCRIPTS.size():
		return LevelCatalog.at(index)
	var g := index - LevelCatalog.SCRIPTS.size()
	var prefix := LevelCatalog.GENERATED_PREFIXES[g / LevelCatalog.GENERATED_PER_CHAPTER]
	var path := "res://levels/defs/%s_%02d.gd" % [
		prefix, g % LevelCatalog.GENERATED_PER_CHAPTER + 1]
	if ResourceLoader.has_cached(path):
		return (load(path) as GDScript).new() as LevelDef
	ResourceLoader.load_threaded_request(path)
	while true:
		var status: int = ResourceLoader.load_threaded_get_status(path)
		if status == ResourceLoader.THREAD_LOAD_LOADED:
			return (ResourceLoader.load_threaded_get(path) as GDScript).new() as LevelDef
		if status == ResourceLoader.THREAD_LOAD_FAILED:
			return (load(path) as GDScript).new() as LevelDef
		await get_tree().process_frame
		if not is_inside_tree():
			return null
	return null


func _process(delta: float) -> void:
	_angle += orbit_speed * delta
	_place()


func _place() -> void:
	var eye := _center + Vector3(sin(_angle) * _radius, _radius * 0.45, cos(_angle) * _radius)
	_camera.look_at_from_position(eye, _center)