extends Node
## W1 visual / performance / scene-richness gate for 005-marble (2026-12-14).
##
## Run:
##   godot --headless --path . res://tools/w1_polish_test.tscn --quit-after 4000
##   godot --headless --path . res://tools/w1_polish_test.tscn --quit-after 4000 \
##       -- section=perf
##
## Sections (comma separated, user arg `section=`):
##   atmo     per-biome atmosphere: glow, layered fog, ambient, colour grading
##   scenery  per-biome environment GEOMETRY, batched into MultiMesh instances
##   pool     pooled effects: pre-built, nothing allocated during a run
##   mats     material and mesh caching (draw-call and memory pressure)
##   gimmick  new level mechanics (turntable, current jet) + probe assists
##   fx       particle budget and the game wiring the pooled effects in
##   ui       HUD visual hierarchy: course progress bar and vignette
##   shader   surface / water shader detail
##   perf     measurement only: object counts per level, no assertions
##   guard    difficulty must not have moved: level count and marble feel
##
## Prints W1_OK / W1_FAIL lines, one W1_<SECTION>_PASS/FAIL per section, then
## W1_PASS or W1_FAIL count=N. Exit 0 only when every executed section passes.
##
## Everything the W1 work adds is looked up dynamically (has_method / get), so
## this script still COMPILES against the un-polished tree and reports a clean
## RED instead of a parse error. Nothing here starts gameplay or writes a save:
## GameState.persist is off.

const BIOME_DIR := "res://resources/biomes"
const BIOMES: Array[String] = [
	"meadow", "jungle", "desert", "canyon", "tundra", "moon", "night", "dusk",
	"ember", "foundry", "glasshouse", "aurora", "reef", "tidal", "storm",
]
## Biome fields the atmosphere block must expose.
const ATMO_FIELDS: Array[String] = [
	"fog_density", "fog_height", "ambient_energy", "glow_intensity",
	"glow_bloom", "glow_threshold", "exposure", "contrast", "saturation",
]
## Levels the perf section builds: hand-built, trail-built and one from each
## generated chapter, so the numbers are not one level's accident.
const PERF_LEVELS: Array[int] = [0, 1, 33, 60, 108, 156, 204, 252, 299]
## Levels the particle budget is checked on.
const FX_LEVELS: Array[int] = [0, 1, 7, 17, 33, 60, 156, 252]
## Total CPUParticles3D particles one level may hold at once. Mobile budget:
## motes + trail sparkles + splash + the pooled bursts, rings and puffs.
const PARTICLE_BUDGET := 190
## MeshInstance3D count divided by distinct mesh count: how many instances
## share one mesh. A level that builds a mesh per box sits at 1.0.
const MESH_REUSE_FLOOR := 2.0

var _fails := 0


func _ready() -> void:
	GameState.persist = false
	var sections := "all"
	for arg in OS.get_cmdline_user_args():
		var kv := arg.split("=", true, 1)
		if kv.size() == 2 and kv[0] == "section":
			sections = kv[1]
	var list := sections.split(",")
	if _wants(list, "atmo"):
		_sec_atmo()
	if _wants(list, "scenery"):
		_sec_scenery()
	if _wants(list, "pool"):
		_sec_pool()
	if _wants(list, "mats"):
		_sec_mats()
	if _wants(list, "gimmick"):
		await _sec_gimmick()
	if _wants(list, "fx"):
		_sec_fx()
	if _wants(list, "ui"):
		_sec_ui()
	if _wants(list, "shader"):
		_sec_shader()
	if _wants(list, "perf"):
		_sec_perf()
	if _wants(list, "guard"):
		_sec_guard()
	if _fails == 0:
		print("W1_PASS")
		get_tree().quit(0)
		return
	print("W1_FAIL count=%d" % _fails)
	get_tree().quit(1)


func _wants(list: Array, name: String) -> bool:
	return list.has("all") or list.has(name)


func _expect(cond: bool, what: String) -> void:
	if cond:
		print("W1_OK: ", what)
	else:
		_fails += 1
		print("W1_FAIL: ", what)


func _report(name: String, before: int) -> void:
	if _fails == before:
		print("W1_%s_PASS" % name)
	else:
		print("W1_%s_FAIL count=%d" % [name, _fails - before])


static func _text(path: String) -> String:
	var file := FileAccess.open(path, FileAccess.READ)
	return "" if file == null else file.get_as_text()


## True when a script declares a method (static ones included).
static func _declares(script: Script, method: String) -> bool:
	return script != null and script.has_method(method)


static func _has_field(object: Object, property: String) -> bool:
	for entry in object.get_property_list():
		if entry.name == property:
			return true
	return false


## A fresh level holder plus its builder. The caller frees the holder.
func _build(biome: Biome) -> Array:
	var holder := Node3D.new()
	holder.name = "Holder"
	add_child(holder)
	return [holder, LevelBuilder.new(holder, biome)]


# --- atmo -------------------------------------------------------------------


func _sec_atmo() -> void:
	var before := _fails
	var atmosphere: GDScript = load("res://world/atmosphere.gd")
	var usable: bool = atmosphere != null and _declares(atmosphere, "apply")
	_expect(usable, "world/atmosphere.gd exists and declares apply()")
	var meadow: Biome = load(BIOME_DIR + "/meadow.tres")
	var missing: Array[String] = []
	for field in ATMO_FIELDS:
		if not _has_field(meadow, field):
			missing.append(field)
	_expect(missing.is_empty(),
			"Biome carries the atmosphere block (missing: %s)" % ", ".join(missing))
	if not usable or not missing.is_empty():
		_report("ATMO", before)
		return
	var env: Environment = load("res://resources/environments/day_sky.tres").duplicate(true)
	atmosphere.call("apply", env, meadow, null)
	_expect(env.glow_enabled \
			and absf(env.glow_intensity - float(meadow.get("glow_intensity"))) < 0.001,
			"apply() drives glow from the biome (intensity %.3f)" % env.glow_intensity)
	_expect(absf(env.glow_bloom - float(meadow.get("glow_bloom"))) < 0.001 \
			and absf(env.glow_hdr_threshold - float(meadow.get("glow_threshold"))) < 0.001,
			"apply() drives bloom and the HDR threshold (bloom %.3f, threshold %.2f)" % [
				env.glow_bloom, env.glow_hdr_threshold])
	_expect(env.fog_enabled \
			and absf(env.fog_density - float(meadow.get("fog_density"))) < 0.0005,
			"apply() drives fog density from the biome (%.3f)" % env.fog_density)
	_expect(env.fog_height > 0.0 and env.fog_height_density >= 0.0 \
			and not is_equal_approx(env.fog_height_density, 1.0),
			"apply() adds a height fog layer (height %.1f, density %.2f)" % [
				env.fog_height, env.fog_height_density])
	_expect(env.fog_depth_end > env.fog_depth_begin,
			"apply() keeps a graded depth fog range (%.0f..%.0f)" % [
				env.fog_depth_begin, env.fog_depth_end])
	_expect(env.ambient_light_source == Environment.AMBIENT_SOURCE_SKY \
			and absf(env.ambient_light_energy - float(meadow.get("ambient_energy"))) < 0.001,
			"apply() sets ambient energy from the biome (%.3f)" % env.ambient_light_energy)
	_expect(absf(env.tonemap_exposure - float(meadow.get("exposure"))) < 0.001,
			"apply() sets tone-map exposure from the biome (%.3f)" % env.tonemap_exposure)
	_expect(env.adjustment_enabled, "apply() turns on colour grading")
	_expect(absf(env.adjustment_contrast - float(meadow.get("contrast"))) < 0.001 \
			and absf(env.adjustment_saturation - float(meadow.get("saturation"))) < 0.001,
			"grading takes contrast and saturation from the biome (%.2f / %.2f)" % [
				env.adjustment_contrast, env.adjustment_saturation])
	var aurora: Biome = load(BIOME_DIR + "/aurora.tres")
	var second: Environment = load(
		"res://resources/environments/day_sky.tres").duplicate(true)
	atmosphere.call("apply", second, aurora, null)
	_expect(absf(second.glow_intensity - env.glow_intensity) > 0.01 \
			and absf(second.fog_density - env.fog_density) > 0.0005 \
			and absf(second.adjustment_saturation - env.adjustment_saturation) > 0.005,
			"two biomes get different glow, fog and grading")
	_report("ATMO", before)


# --- scenery ----------------------------------------------------------------


func _sec_scenery() -> void:
	var before := _fails
	var probe: Array = _build(load(BIOME_DIR + "/meadow.tres"))
	var probe_builder = probe[1]
	if not probe_builder.has_method("scenery_stats"):
		_expect(false, "LevelBuilder.scenery_stats() reports what scenery built")
		(probe[0] as Node).queue_free()
		_report("SCENERY", before)
		return
	var styles := {}
	var signatures := {}
	var batched := 0
	var dense := 0
	var collision_free := true
	for name in BIOMES:
		var built: Array = _build(load(BIOME_DIR + "/%s.tres" % name))
		var holder: Node3D = built[0]
		var builder = built[1]
		builder.floor(0.0, 0.0, 8.0, 8.0, 0.0)
		builder.scenery(7)
		var stats: Dictionary = builder.scenery_stats()
		styles[int(stats.get("style", -1))] = true
		var kinds := Array(stats.get("kinds", PackedStringArray()))
		kinds.sort()
		signatures["|".join(kinds)] = true
		if int(stats.get("batches", 0)) >= 1:
			batched += 1
		if int(stats.get("instances", 0)) >= 12:
			dense += 1
		var scenery := holder.get_node_or_null("Scenery")
		if scenery != null and _count_colliders(scenery) > 0:
			collision_free = false
		holder.queue_free()
	_expect(styles.size() >= 8,
			"biomes use %d distinct scenery geometry styles (need >= 8)" % styles.size())
	_expect(signatures.size() >= 8,
			"biomes build %d distinct sets of geometry kinds (need >= 8)" % signatures.size())
	_expect(batched == BIOMES.size(),
			"every biome batches its scenery into MultiMesh instances (%d/%d)" % [
				batched, BIOMES.size()])
	_expect(dense == BIOMES.size(),
			"every biome places at least 12 props (%d/%d)" % [dense, BIOMES.size()])
	_expect(collision_free, "scenery carries no collision, so difficulty cannot move")
	_report("SCENERY", before)


func _count_colliders(node: Node) -> int:
	var total := 0
	if node is CollisionShape3D or node is CollisionObject3D:
		total += 1
	for child in node.get_children():
		total += _count_colliders(child)
	return total


# --- pool -------------------------------------------------------------------


func _sec_pool() -> void:
	var before := _fails
	var script: GDScript = load("res://effects/fx_pool.gd")
	_expect(script != null and script.can_instantiate(),
			"effects/fx_pool.gd exists and instantiates")
	if script == null:
		_report("POOL", before)
		return
	var pool: Node = script.new()
	add_child(pool)
	var methods_ok: bool = pool.has_method("ring") and pool.has_method("puff") \
			and pool.has_method("spray")
	_expect(methods_ok, "FxPool exposes ring(), puff() and spray()")
	var children_before := pool.get_child_count()
	_expect(children_before >= 6,
			"FxPool pre-builds its children at _ready (%d)" % children_before)
	if methods_ok:
		var objects_before := int(Performance.get_monitor(Performance.OBJECT_COUNT))
		for index in 120:
			pool.call("ring", Vector3(index, 0.0, 0.0), Color.RED, 1.0)
			pool.call("puff", Vector3.ZERO, Color.WHITE)
			pool.call("spray", Vector3.UP, Color.GREEN, 1.0)
		var growth := int(Performance.get_monitor(
			Performance.OBJECT_COUNT)) - objects_before
		_expect(growth < 12,
				"360 effect calls allocate nothing measurable (objects +%d)" % growth)
		_expect(pool.get_child_count() == children_before,
				"the pool never grows mid-run (%d -> %d children)" % [
					children_before, pool.get_child_count()])
	else:
		_expect(false, "360 effect calls allocate nothing measurable (no API)")
	var budget := -1
	if pool.has_method("particle_budget"):
		budget = int(pool.call("particle_budget"))
		# Independent recount: derive the cap from the pool's own published
		# constants instead of trusting the internal _budget the pool computed
		# (W1 critique 2/6: the old assertion compared the pool's number with
		# itself, so a wrong per-kind amount could never be caught).
		var expect_budget := (int(pool.get("SPRAY_AMOUNT"))
				+ int(pool.get("PUFF_AMOUNT")) + int(pool.get("SPARK_AMOUNT"))) \
				* int(pool.get("SLOTS"))
		_expect(budget == expect_budget,
				"FxPool budget matches an independent recount (%d == %d)" \
				% [budget, expect_budget])
	_expect(budget >= 0 and budget <= PARTICLE_BUDGET,
			"FxPool reports a particle budget within cap (%d <= %d)" % [
				budget, PARTICLE_BUDGET])
	pool.queue_free()
	_report("POOL", before)


# --- mats -------------------------------------------------------------------


func _sec_mats() -> void:
	var before := _fails
	var mats: GDScript = load("res://world/mats.gd")
	var wanted: Array[String] = [
		"solid_shared", "glow_shared", "ghost_shared", "box_shared", "cylinder_shared",
	]
	var absent: Array[String] = []
	for method in wanted:
		if not _declares(mats, method):
			absent.append(method)
	_expect(absent.is_empty(),
			"Mats offers cached factories (missing: %s)" % ", ".join(absent))
	if absent.is_empty():
		var handle = mats.new()
		var first: Material = handle.call("solid_shared", Color(0.4, 0.5, 0.6), 0.5)
		var second: Material = handle.call("solid_shared", Color(0.4, 0.5, 0.6), 0.5)
		_expect(first != null and first == second,
				"Mats.solid_shared returns one material per recipe")
		_expect(handle.call("solid_shared", Color(0.4, 0.5, 0.6), 0.9) != first,
				"a different roughness gets its own material")
		_expect(handle.call("glow_shared", Color(0.9, 0.4, 0.1), 1.2) \
				== handle.call("glow_shared", Color(0.9, 0.4, 0.1), 1.2),
				"Mats.glow_shared caches per colour and energy")
		_expect(handle.call("ghost_shared", Color(0.2, 0.8, 0.9), 0.3) \
				== handle.call("ghost_shared", Color(0.2, 0.8, 0.9), 0.3),
				"Mats.ghost_shared caches per colour and alpha")
		var box_a: Mesh = handle.call("box_shared", Vector3(3.0, 0.5, 3.0))
		var box_b: Mesh = handle.call("box_shared", Vector3(3.0, 0.5, 3.0))
		_expect(box_a != null and box_a == box_b,
				"Mats.box_shared reuses one mesh per size")
		_expect(handle.call("box_shared", Vector3(4.0, 0.5, 3.0)) != box_a,
				"a different box size gets its own mesh")
		handle = null
	else:
		_expect(false, "cached material and mesh factories behave (no API)")
	var stats := _level_stats(33)
	var ratio := float(stats["mesh_instances"]) / maxf(1.0, float(stats["unique_meshes"]))
	print("W1_PERF level=33 mesh_instances=%d unique_meshes=%d reuse=%.2f unique_materials=%d" % [
		stats["mesh_instances"], stats["unique_meshes"], ratio, stats["unique_materials"]])
	_expect(ratio >= MESH_REUSE_FLOOR,
			"a built level reuses its meshes (%.2f instances per mesh, floor %.1f)" % [
				ratio, MESH_REUSE_FLOOR])
	_report("MATS", before)


# --- gimmick ----------------------------------------------------------------


func _sec_gimmick() -> void:
	var before := _fails
	var turntable: GDScript = load("res://gimmicks/turntable.gd")
	var jet: GDScript = load("res://gimmicks/current_jet.gd")
	_expect(turntable != null and turntable.can_instantiate(),
			"gimmicks/turntable.gd exists and instantiates")
	_expect(jet != null and jet.can_instantiate(),
			"gimmicks/current_jet.gd exists and instantiates")
	var built: Array = _build(load(BIOME_DIR + "/meadow.tres"))
	var holder: Node3D = built[0]
	var builder = built[1]
	var has_api: bool = builder.has_method("turntable") and builder.has_method("jet")
	_expect(has_api, "LevelBuilder exposes turntable() and jet()")
	if has_api:
		builder.floor(0.0, 0.0, 10.0, 10.0, 0.0)
		var disc: Node3D = builder.turntable(Vector3(0.0, 0.0, -6.0), 3.2, 0.9)
		var stream: Node3D = builder.jet(Vector3(4.0, 0.0, -12.0),
				Vector3(0.0, 0.0, -1.0), 6.0, 9.0)
		_expect(disc is AnimatableBody3D,
				"a turntable is a body the marble can stand on")
		_expect(stream is Area3D, "a current jet is an area that pushes the marble")
		_expect(int(builder.turntables.size()) == 1 and int(builder.jets.size()) == 1,
				"the builder records the turntables and jets it placed")
		var spin_before := disc.rotation.y
		for _frame in 12:
			await get_tree().physics_frame
		_expect(not is_equal_approx(disc.rotation.y, spin_before),
				"the turntable actually turns (%.2f -> %.2f rad)" % [
					spin_before, disc.rotation.y])
		_expect(_count_meshes(disc) >= 2,
				"a turntable has real geometry, not a plain disc (%d meshes)" \
				% _count_meshes(disc))
		_expect(_count_meshes(stream) >= 2,
				"a current jet shows its nozzle and its cone (%d meshes)" \
				% _count_meshes(stream))
		_expect(_count_meshes(stream) >= 2 and (stream as Area3D).monitorable,
				"the jet area can hear the marble arrive")
	else:
		_expect(false, "turntable and jet place, spin and push (no builder API)")
	holder.queue_free()
	var probe_text := _text("res://tools/difficulty_probe.gd")
	_expect("Turntable" in probe_text and "CurrentJet" in probe_text,
			"the difficulty probe knows the new gimmicks are gap assists")
	_report("GIMMICK", before)


func _count_meshes(node: Node) -> int:
	var total := 0
	if node is MeshInstance3D or node is MultiMeshInstance3D:
		total += 1
	for child in node.get_children():
		total += _count_meshes(child)
	return total


# --- fx ---------------------------------------------------------------------


func _sec_fx() -> void:
	var before := _fails
	var game_text := _text("res://game/game.gd")
	_expect("fx_pool.gd" in game_text or "FxPool" in game_text,
			"game.gd wires the pooled effects in")
	_expect("_fx.ring(" in game_text or "_fx.spray(" in game_text \
			or "_fx.puff(" in game_text,
			"a collect, a landing or a bump fires a pooled effect")
	var scene_text := _text("res://game/game.tscn")
	_expect("FxPool" in scene_text or "fx_pool.gd" in scene_text,
			"game.tscn holds the FxPool node")
	var worst := 0
	var worst_level := -1
	for index in FX_LEVELS:
		var stats := _level_stats(index)
		if int(stats["particles"]) > worst:
			worst = int(stats["particles"])
			worst_level = index
	_expect(worst <= PARTICLE_BUDGET,
			"a level stays inside the particle budget (worst %d at level %d, cap %d)" % [
				worst, worst_level, PARTICLE_BUDGET])
	_report("FX", before)


# --- ui ---------------------------------------------------------------------


func _sec_ui() -> void:
	var before := _fails
	var hud_script: GDScript = load("res://ui/hud.gd")
	_expect(hud_script != null, "ui/hud.gd loads")
	if hud_script == null:
		_report("UI", before)
		return
	var hud: Control = hud_script.new()
	add_child(hud)
	_expect(hud.has_method("set_progress"), "Hud exposes set_progress()")
	_expect(hud.find_child("CourseProgress", true, false) != null,
			"the HUD has a course progress bar")
	_expect(hud.find_child("Vignette", true, false) != null,
			"the HUD has a vignette for depth and focus")
	_expect("set_progress(" in _text("res://game/game.gd"),
			"game.gd feeds the progress bar")
	hud.queue_free()
	_report("UI", before)


# --- shader -----------------------------------------------------------------


func _sec_shader() -> void:
	var before := _fails
	var surface := _text("res://world/surface.gdshader")
	_expect("grain" in surface and "bevel" in surface,
			"surface.gdshader adds grain and a bevelled tile edge")
	_expect("jitter" in surface, "surface.gdshader varies each tile instead of tiling flat")
	var water := _text("res://world/water.gdshader")
	_expect("foam" in water, "water.gdshader draws foam at the edges")
	_expect("NORMAL" in water, "water.gdshader shades a real wave normal, not flat colour")
	_report("SHADER", before)


# --- perf (measurement only) -------------------------------------------------


func _sec_perf() -> void:
	var before := _fails
	var totals := {}
	for index in PERF_LEVELS:
		var stats := _level_stats(index)
		var line := "W1_PERF level=%3d nodes=%5d mesh_instances=%5d unique_meshes=%4d" % [
			index, stats["nodes"], stats["mesh_instances"], stats["unique_meshes"]]
		line += " unique_materials=%4d multimeshes=%2d particles=%3d build_ms=%.1f" % [
			stats["unique_materials"], stats["multimeshes"], stats["particles"],
			stats["build_ms"]]
		print(line)
		for key in stats:
			if key == "build_ms":
				totals[key] = float(totals.get(key, 0.0)) + float(stats[key])
			else:
				totals[key] = int(totals.get(key, 0)) + int(stats[key])
	var summary := "W1_PERF_SUMMARY levels=%d nodes=%d mesh_instances=%d unique_meshes=%d" % [
		PERF_LEVELS.size(), totals.get("nodes", 0), totals.get("mesh_instances", 0),
		totals.get("unique_meshes", 0)]
	summary += " unique_materials=%d multimeshes=%d particles=%d build_ms_avg=%.1f" % [
		totals.get("unique_materials", 0), totals.get("multimeshes", 0),
		totals.get("particles", 0),
		float(totals.get("build_ms", 0.0)) / maxf(1.0, float(PERF_LEVELS.size()))]
	print(summary)
	_report("PERF", before)


## Builds one level for real and counts what it put in the tree.
func _level_stats(index: int) -> Dictionary:
	var def: LevelDef = LevelCatalog.at(index)
	var holder := Node3D.new()
	add_child(holder)
	var started := Time.get_ticks_usec()
	var builder := LevelBuilder.new(holder, def.biome)
	def.build(builder)
	var build_ms := float(Time.get_ticks_usec() - started) / 1000.0
	var meshes := {}
	var materials := {}
	var instances := 0
	var batches := 0
	var particles := 0
	var nodes := 0
	var stack: Array[Node] = [holder]
	while not stack.is_empty():
		var node: Node = stack.pop_back()
		nodes += 1
		if node is MultiMeshInstance3D:
			batches += 1
			var batch := node as MultiMeshInstance3D
			var multi := batch.multimesh
			if multi != null and multi.mesh != null:
				meshes[multi.mesh.get_instance_id()] = true
			var batched_material: Material = batch.material_override
			if batched_material != null:
				materials[batched_material.get_instance_id()] = true
		if node is MeshInstance3D:
			instances += 1
			var instance := node as MeshInstance3D
			if instance.mesh != null:
				meshes[instance.mesh.get_instance_id()] = true
			var used: Material = instance.material_override
			if used == null:
				used = instance.active_material
			if used != null:
				materials[used.get_instance_id()] = true
		if node is CPUParticles3D:
			particles += (node as CPUParticles3D).amount
		for child in node.get_children():
			stack.append(child)
	holder.queue_free()
	return {
		"nodes": nodes,
		"mesh_instances": instances,
		"unique_meshes": meshes.size(),
		"unique_materials": materials.size(),
		"multimeshes": batches,
		"particles": particles,
		"build_ms": build_ms,
	}


# --- guard ------------------------------------------------------------------


func _sec_guard() -> void:
	var before := _fails
	_expect(LevelCatalog.count() == 300,
			"the level count is untouched at 300 (got %d)" % LevelCatalog.count())
	var marble = load("res://player/marble.gd").new()
	_expect(absf(marble.max_speed - 12.0) < 0.001,
			"max_speed is still 12.0 (got %.2f)" % marble.max_speed)
	# 2026-12-23 feel pass v2 (commit 68f9dea) raised coyote_time 0.20 -> 0.30
	# and jump_buffer_time 0.22 -> 0.30 on purpose; the guard was never updated
	# and has been failing since. Expectations realigned to the shipped values.
	_expect(absf(marble.coyote_time - 0.30) < 0.001,
			"coyote_time is still 0.30 (got %.2f)" % marble.coyote_time)
	_expect(absf(marble.jump_buffer_time - 0.30) < 0.001,
			"jump_buffer_time is still 0.30 (got %.2f)" % marble.jump_buffer_time)
	_expect(absf(marble.jump_speed - 7.5) < 0.001,
			"jump_speed is still 7.5 (got %.2f)" % marble.jump_speed)
	marble.free()
	_report("GUARD", before)
