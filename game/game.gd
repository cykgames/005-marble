extends Node3D
## Gameplay root. Builds the level, then referees it: the clock, the gems, the
## running power-ups, falls and the finish.
##
## Everything here is a connection or a hand-off. Gimmicks act on the marble by
## themselves; this script only hears about the things that change the state of
## the run. What each power-up actually *does* is decided here, next to the
## objects it affects.

const ENVIRONMENT := preload("res://resources/environments/day_sky.tres")
## VFX v2: the shared kit, for the marble's contact shadow and inner glow.
const GlowFx = preload("res://fx/glow_fx.gd")
## Pause between crossing the finish and the results card, so the moment lands.
const FINISH_HOLD_SECONDS := 0.9
## A guard is popped when the marble is at least this far above it and falling
## at least this fast, and the marble bounces off at the speed below.
const STOMP_HEIGHT := 0.25
const STOMP_SPEED := 1.0
const STOMP_BOUNCE := 8.0
## How long the marble must rest on solid ground before that spot is taken as
## the new respawn point (2026-12-23 feel pass v2).
const SAFE_DWELL := 0.25

@export_group("Power-up tuning")
## Jump speed multiplier while super jump runs. At 1.85 a jump is about three
## and a half times as high.
@export var super_jump_scale: float = 1.85
## Top speed and torque multiplier while boost runs, and the shove on pickup.
@export var boost_scale: float = 1.6
@export var boost_kick: float = 16.0
## Gravity multiplier on the way down while the plane is out. Going up is
## untouched: it slows a fall, it does not make a jump higher.
@export var plane_fall: float = 0.3
## Top speed multiplier while slowed, and what being heavy does to jumps and
## to gravity.
@export var slow_scale: float = 0.45
@export var heavy_jump: float = 0.62
@export var heavy_gravity: float = 1.5
## How far the magnet reaches for gems, and how fast it drags them in.
@export var magnet_radius: float = 7.0
@export var magnet_pull: float = 16.0

@onready var _world: WorldEnvironment = $WorldEnvironment
@onready var _sun: DirectionalLight3D = $Sun
@onready var _camera: GameCamera = $Camera3D
@onready var _marble: Marble = $Marble
@onready var _bursts: BurstEmitter = $BurstEmitter
@onready var _level_root: Node3D = $Level
@onready var _hud: Hud = $HUDLayer/Hud
@onready var _results: ResultsCard = $ResultsLayer/ResultsCard
@onready var _cheats: Cheats = $Cheats
## The pooled one-shot effects: rings, sprays and puffs, all built at load.
@onready var _fx: FxPool = $Fx

var _level: LevelDef
var _builder: LevelBuilder
var _time: float = 0.0
var _running: bool = false
var _finished: bool = false
var _gems_collected: int = 0
var _respawn_position := Vector3.ZERO
## Seconds the marble has been standing on solid ground. Every SAFE_DWELL
## seconds its spot replaces the respawn position, so a fall puts the marble
## back on the ledge it fell from instead of at the last ring (2026-12-23
## feel pass v2).
var _safe_dwell: float = 0.0
## Straight-line distance from the start gate to the pad, for the course bar.
## The bar measures how much of that is left, so it is a distance to the goal
## rather than a score, and it is allowed to go backwards on a detour.
var _course_span: float = 1.0
## Seconds left on each running effect, keyed by [enum PowerUps.Kind].
var _effects: Dictionary[int, float] = {}
var _seen_kinds: Dictionary[int, bool] = {}
var _keys: int = 0
## True once this run has picked up the level's secret diamond.
var _secret_found: bool = false
## Set by the first cheat that touches the run. A cheated run is not recorded.
var _cheated: bool = false
## Gravity multiplier for this run: the level's own, unless a cheat changed it.
var _base_gravity: float = 1.0
var _endless_air_jumps: bool = false
var _speed_cheat: float = 1.0
## The marble's own tuning, read once, so effects scale it rather than drift it.
var _marble_jump_speed: float = 0.0
var _marble_max_speed: float = 0.0
var _marble_roll_torque: float = 0.0
## Night levels: the light the marble carries, and whether a flare is up.
var _lamp: OmniLight3D = null
var _lit: bool = true
var _light_tween: Tween
var _wind_streaks: CPUParticles3D = null
## Trail sparkles behind a fast marble, and the biome sheen shell on it.
var _sparkles: CPUParticles3D = null
## VFX v2: contact shadow under the marble and a faint additive halo on it.
## Both live at the top level and follow the marble by hand: the marble body
## spins as it rolls, so a child node would spin its shadow out of flat.
var _marble_shadow: MeshInstance3D = null
var _marble_halo: MeshInstance3D = null
## Gravity on the marble before the plane has its say.
var _gravity: float = 1.0
## The wing flown over the marble while that power-up runs.
var _wing: Node3D = null


func _ready() -> void:
	# VFX: the kit's post pass — soft bloom, vignette, grain, flash. The
	# threshold is raised well above the kit default (0.55) because this game's
	# pastel biomes are bright by design: at the default the whole white floor
	# blooms and the frame washes out. Only emissive accents (gems, goal beam,
	# portals, trim) clear 0.85.
	VisualFx.configure({
		"bloom_strength": 0.35,
		"bloom_threshold": 0.85,
		"vignette": 0.28,
		"grain": 0.015,
	})
	_level = LevelCatalog.at(GameState.current_level)
	# Music: crossfade to the track that fits this level's biome and weather.
	Music.play_track(Music.track_for_level(_level, GameState.current_level))
	# A private copy: the palette is written into it, and the shared resource
	# must not carry one level's colours into the next.
	var environment: Environment = ENVIRONMENT.duplicate(true)
	_level.biome.apply(environment, _sun)
	_world.environment = environment

	_builder = LevelBuilder.new(_level_root, _level.biome)
	_level.build(_builder)
	# The hand-written levels predate the environment geometry and never ask for
	# it, which left most biome scenery recipes with no level that showed them.
	# Seeded from the level's id so the skyline is the same on every retry.
	_builder.scenery_if_unplaced(int(_level.id.hash()))
	_connect_level()

	_respawn_position = _builder.start_position
	_marble.global_position = _respawn_position
	_base_gravity = _level.gravity_scale
	_marble_jump_speed = _marble.jump_speed
	_marble_max_speed = _marble.max_speed
	_marble_roll_torque = _marble.roll_torque
	_marble.landed.connect(_on_marble_landed)
	_marble.jumped.connect(_on_marble_jumped)
	_camera.follow(_marble, _builder.start_yaw)

	if _level.dark:
		_build_night()
	if _level.wind != Vector3.ZERO:
		_build_wind()
	_build_marble_sheen()
	_build_marble_ground_fx()
	_build_trail_sparkles()
	_hud.setup(GameState.current_level + 1, _level, _builder.gems.size(),
		GameState.best_time(_level))
	_course_span = maxf(1.0, _builder.start_position.distance_to(
		_builder.finish.global_position))
	_hud.set_progress(0.0)
	_hud.set_secret(GameState.has_secret(_level))
	_apply_effects()
	_results.next_pressed.connect(_on_next_pressed)
	_results.retry_pressed.connect(SceneManager.restart_level)
	_results.levels_pressed.connect(SceneManager.goto_level_select)
	_cheats.entered.connect(_on_cheat_entered)
	_run_countdown()


func _connect_level() -> void:
	for gem in _builder.gems:
		gem.collected.connect(_on_gem_collected)
	for pickup in _builder.pickups:
		pickup.taken.connect(_on_pickup_taken)
	for checkpoint in _builder.checkpoints:
		checkpoint.reached.connect(_on_checkpoint_reached)
	for tip in _builder.tips:
		tip.entered.connect(_on_tip_entered)
	for hazard in _builder.hazards:
		hazard.entered.connect(_on_hazard_entered)
	for enemy in _builder.enemies:
		enemy.target = _marble
		enemy.touched.connect(_on_enemy_touched)
		enemy.shot_struck.connect(_on_hazard_entered.bind(null))
	for portal in _builder.portals:
		portal.used.connect(_on_portal_used)
	for key in _builder.keys:
		key.collected.connect(_on_key_collected)
	if _builder.secret_diamond != null:
		_builder.secret_diamond.collected.connect(_on_secret_collected)
		if GameState.has_secret(_level):
			_builder.secret_diamond.dim()
	for cannon in _builder.cannons:
		cannon.fired.connect(_on_cannon_fired)
	for gate in _builder.gates:
		gate.touched.connect(_on_gate_touched)
	if _builder.finish != null:
		_builder.finish.reached.connect(_on_finish_reached)
		# A level with no gems has nothing to wait for.
		_builder.finish.locked = not _builder.gems.is_empty()


## Holds the marble still while the player reads the level name.
func _run_countdown() -> void:
	_hud.show_banner(_level.title, 0.9)
	Audio.play(&"count", -3.0)
	await get_tree().create_timer(1.2).timeout
	if not is_inside_tree():
		return
	_hud.show_banner("GO", 0.4, Color(0.5, 1.0, 0.65))
	Audio.play(&"go", -3.0)
	_marble.control_enabled = true
	_running = true


func _unhandled_input(event: InputEvent) -> void:
	# Touch build: no mouse capture. The camera auto-follows the marble and
	# Q/E (or the gamepad right stick) turn it; capturing the pointer would
	# fight the on-screen stick on mobile.
	if event.is_action_pressed(&"restart"):
		SceneManager.restart_level()
		get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	_hud.set_time(_time, _effects.has(PowerUps.Kind.STOPWATCH))
	_hud.set_underwater(_marble.in_water)
	if _builder != null and _builder.finish != null:
		# Distance left to the pad, as a fraction of the straight line from the
		# start gate. A winding level's bar therefore moves at its own pace, and
		# a detour puts it back a little: both are honest, and neither needs the
		# level to declare a path.
		_hud.set_progress(1.0 - clampf(_marble.global_position.distance_to(
			_builder.finish.global_position) / _course_span, 0.0, 1.0))
	if _wing != null and _wing.visible:
		# Over the marble, nose to the way it is travelling.
		_wing.global_position = _marble.global_position + Vector3.UP * 1.05
		var heading := Vector3(_marble.linear_velocity.x, 0.0, _marble.linear_velocity.z)
		if heading.length() > 1.0:
			_wing.rotation.y = lerp_angle(_wing.rotation.y, atan2(-heading.x, -heading.z),
				minf(1.0, 8.0 * delta))
	if _lamp != null:
		_lamp.global_position = _marble.global_position + Vector3.UP * 1.8
	if _wind_streaks != null:
		_wind_streaks.global_position = _marble.global_position + Vector3.UP * 2.0 \
			- _level.wind.normalized() * 9.0
	if _sparkles != null:
		# Sparkles only while rolling fast on the ground: a trail in mid-air
		# reads as a bug, and at rest they would just sit under the marble.
		_sparkles.global_position = _marble.global_position
		var roll_speed := Vector2(_marble.linear_velocity.x,
			_marble.linear_velocity.z).length()
		_sparkles.emitting = _marble.grounded and roll_speed > 7.0
	if _marble_shadow != null:
		# The contact shadow sits on the track under the marble and only shows
		# while it is actually on the ground: a shadow hanging in mid-air after
		# a jump reads as a bug, and the blob is the cue that grounds the ball.
		_marble_shadow.global_position = _marble.global_position \
				+ Vector3(0.0, -Marble.RADIUS - 0.02, 0.0)
		_marble_shadow.visible = _marble.grounded
	if _marble_halo != null:
		_marble_halo.global_position = _marble.global_position
	for kind in Hud.EFFECT_KINDS:
		_hud.set_effect(kind, minf(1.0, _effects.get(kind, 0.0) / PowerUps.duration(kind)))


func _physics_process(delta: float) -> void:
	if not _running:
		return
	if not _effects.has(PowerUps.Kind.STOPWATCH):
		_time += delta
	_tick_effects(delta)
	if _effects.has(PowerUps.Kind.MAGNET):
		_pull_gems(delta)
	if _effects.has(PowerUps.Kind.PLANE):
		# Only on the way down, and not under water.
		var falling := _marble.linear_velocity.y < 0.0 and not _marble.in_water
		_marble.gravity_scale = _gravity * (plane_fall if falling else 1.0)
	if _level.wind != Vector3.ZERO and not _marble.in_water \
			and not _effects.has(PowerUps.Kind.GRIP):
		_marble.apply_central_force(_level.wind * _marble.mass)
	_remember_safe_ground(delta)
	if _marble.global_position.y < _builder.fall_limit():
		_respawn()


## Forgiving falls: while the marble rests on solid, stationary ground its
## position slowly becomes the new respawn point. A slip off a gap then costs
## the jump, not the walk back from the last ring.
func _remember_safe_ground(delta: float) -> void:
	if not _marble.on_stable_ground() or _marble.in_water:
		_safe_dwell = 0.0
		return
	_safe_dwell += delta
	if _safe_dwell >= SAFE_DWELL:
		_safe_dwell = 0.0
		_respawn_position = _marble.global_position + Vector3.UP * (Marble.RADIUS + 0.1)


# --- Gems and the finish ----------------------------------------------------


func _on_gem_collected(gem: Gem) -> void:
	_gems_collected += 1
	var total := _builder.gems.size()
	_hud.set_gems(_gems_collected, total)
	_bursts.burst(gem.global_position + Vector3.UP * Gem.HOVER, gem.color)
	# A ring on the ground says *here*, which a spray alone does not: the spray
	# says something happened, the ring says where, and the two together are why
	# a pickup taken at the far edge of the screen is still legible.
	_fx.ring(gem.global_position, gem.color)
	_fx.spray(gem.global_position + Vector3.UP * Gem.HOVER, gem.color)
	# Each gem rings a little higher than the last, so a level plays a scale.
	Audio.play(&"pickup", 0.0, 0.0, 1.0 + 0.5 * _gems_collected / maxf(1.0, total))
	if _gems_collected >= total:
		_builder.finish.locked = false
		_hud.show_banner("FINISH OPEN", 0.9, FinishPad.OPEN_COLOR)
		Audio.play(&"unlock", -2.0)


func _on_finish_reached(pad: FinishPad) -> void:
	if _finished or not _running:
		return
	if pad.locked:
		var left := _builder.gems.size() - _gems_collected
		_hud.show_tip("%d gem%s still to find." % [left, "" if left == 1 else "s"])
		return
	_finished = true
	_running = false
	_marble.control_enabled = false
	# Heavy damping lets the marble settle on the pad instead of rolling off it.
	_marble.linear_damp = 4.0
	_marble.angular_damp = 4.0
	_clear_effects()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Audio.play(&"finish")
	_hud.flash(Color(1, 1, 1, 0.35))
	# VFX: a soft warm-white bloom wash to land the level clear.
	VisualFx.flash(Color(1.0, 0.95, 0.8), 0.25, 4.0)
	_bursts.burst(pad.global_position + Vector3.UP, FinishPad.OPEN_COLOR)
	_fx.ring(pad.global_position, FinishPad.OPEN_COLOR, 1.6)
	_fx.spray(pad.global_position + Vector3.UP, FinishPad.OPEN_COLOR)
	# A cheated run finishes the level but leaves no trace: no time, no stars,
	# no gems, no secret, and it does not unlock the next level.
	var outcome := GameState.unrecorded_outcome(_level) if _cheated \
		else GameState.complete_level(_level, _time, _builder.gems.size(), _secret_found)
	await get_tree().create_timer(FINISH_HOLD_SECONDS).timeout
	if not is_inside_tree():
		return
	_results.present(_level, _time, outcome,
		GameState.current_level + 1 < LevelCatalog.count())


func _on_next_pressed() -> void:
	SceneManager.play_level(GameState.current_level + 1)


# --- Falling and checkpoints ------------------------------------------------


func _on_checkpoint_reached(checkpoint: Checkpoint) -> void:
	for other in _builder.checkpoints:
		other.active = other == checkpoint
	_respawn_position = checkpoint.spawn_position()
	Audio.play(&"checkpoint", -4.0)


## Red blocks, lit beams and a sentry's shots all end the same way.
func _on_hazard_entered(_zone: TriggerZone) -> void:
	if _running and not _effects.has(PowerUps.Kind.SHIELD):
		_respawn()


## A guard was touched. Landing on it from above, or being shielded, pops it;
## anything else is a trip back to the checkpoint.
func _on_enemy_touched(enemy: Enemy) -> void:
	if not _running:
		return
	var from_above := _marble.global_position.y > enemy.global_position.y + STOMP_HEIGHT \
		and _marble.linear_velocity.y < -STOMP_SPEED
	if _effects.has(PowerUps.Kind.SHIELD) or from_above:
		enemy.defeat()
		_bursts.burst(enemy.global_position + Vector3.UP * Enemy.RADIUS, Enemy.BODY_COLOR)
		Audio.play(&"bumper", -2.0, 0.05, 0.8)
		_camera.add_trauma(0.25)
		if from_above:
			_marble.launch(STOMP_BOUNCE)
		return
	_respawn()


# --- Portals, keys and gates ------------------------------------------------


## Turns the view to face the way the marble was thrown out, then catches up.
func _on_portal_used(exit: Portal) -> void:
	var out := exit.exit_direction()
	_camera.yaw = atan2(-out.x, -out.z)
	await get_tree().physics_frame
	await get_tree().physics_frame
	_camera.snap()


## The secret diamond is in hand. It only counts once the level is finished.
func _on_secret_collected(diamond: SecretDiamond) -> void:
	_secret_found = true
	_hud.set_secret(true)
	_hud.show_banner("SECRET DIAMOND", 1.0, SecretDiamond.COLOR)
	_hud.show_tip("Carry it to the finish to keep it.")
	_bursts.burst(diamond.global_position + Vector3.UP * SecretDiamond.HOVER, SecretDiamond.COLOR)
	_fx.ring(diamond.global_position, SecretDiamond.COLOR, 1.3)
	_fx.spray(diamond.global_position + Vector3.UP * SecretDiamond.HOVER,
			SecretDiamond.COLOR)
	Audio.play(&"unlock", -1.0, 0.0, 1.4)
	Audio.play(&"power_up", -4.0)


func _on_key_collected(key: GateKey) -> void:
	_keys += 1
	_hud.set_keys(_keys)
	_bursts.burst(key.global_position + Vector3.UP, GateKey.COLOR)
	Audio.play(&"checkpoint", -2.0, 0.0, 1.3)


func _on_gate_touched(gate: Gate) -> void:
	if _keys <= 0:
		_hud.show_tip("Locked. There is a key somewhere.")
		return
	_keys -= 1
	_hud.set_keys(_keys)
	gate.open()
	Audio.play(&"unlock", -2.0)


## A cannon's shot is worked out for a plain fall. A plane would carry the
## marble clean over the landing, so the blast tears it away.
func _on_cannon_fired() -> void:
	if _effects.has(PowerUps.Kind.PLANE):
		_end_effect(PowerUps.Kind.PLANE)
		_marble.gravity_scale = _gravity


## Puts the marble back at the last checkpoint. The clock keeps running: a fall
## costs time, not the attempt.
func _respawn() -> void:
	_safe_dwell = 0.0
	_marble.teleport(_respawn_position)
	_camera.add_trauma(0.6)
	_hud.flash(Color(1.0, 0.3, 0.25, 0.4))
	# VFX: a brief red wash over the whole frame, on top of the HUD flash.
	VisualFx.flash(Color(1.0, 0.3, 0.25), 0.3, 5.0)
	Audio.play(&"crash", -4.0)
	# Wait for the teleport to land before the camera jumps to it.
	await get_tree().physics_frame
	await get_tree().physics_frame
	_camera.snap()


func _on_tip_entered(zone: TriggerZone) -> void:
	_hud.show_tip(zone.text)


# --- Power-ups --------------------------------------------------------------


## A pickup takes effect the moment it is touched. Different power-ups run
## side by side; another of one already running adds its time on top.
func _on_pickup_taken(pickup: PowerUpPickup) -> void:
	var kind := pickup.kind
	_bursts.burst(pickup.global_position + Vector3.UP, PowerUps.color(kind))
	if PowerUps.is_ailment(kind):
		# A trap. The shield turns it away; otherwise it lands like a blow.
		if _effects.has(PowerUps.Kind.SHIELD):
			_hud.show_tip("Your shield soaked up the trap.")
			Audio.play(&"bumper", -6.0, 0.0, 1.3)
			return
		Audio.play(&"power_down", -2.0, 0.0, 0.8)
		_camera.add_trauma(0.35)
		_hud.flash(Color(PowerUps.color(kind), 0.3))
		# VFX: the trap lands as a tinted wash, not just a HUD flash.
		VisualFx.flash(Color(PowerUps.color(kind), 1.0), 0.22, 5.0)
	else:
		Audio.play(&"power_up")
	if not _seen_kinds.has(kind):
		_seen_kinds[kind] = true
		_hud.show_tip("%s: %s" % [PowerUps.label(kind), PowerUps.hint(kind)])
	_start_effect(kind)
	if kind == PowerUps.Kind.BOOST:
		# A shove to go with the higher top speed, the way the marble is
		# already heading, or the way the view faces if it is standing still.
		var heading := _marble.linear_velocity
		heading.y = 0.0
		if heading.length_squared() < 1.0:
			heading = Basis(Vector3.UP, _marble.steer_yaw) * Vector3.FORWARD
		_marble.boost(heading, boost_kick)
		Audio.play(&"boost", -4.0)


## Starts an effect, or extends one that is already running. Stacked time is
## capped, so hoarding a respawning pickup cannot bank an effect for ever.
func _start_effect(kind: PowerUps.Kind, seconds: float = -1.0) -> void:
	var duration := PowerUps.duration(kind) if seconds < 0.0 else seconds
	var cap := maxf(duration, PowerUps.duration(kind) * PowerUps.MAX_STACK)
	_effects[kind] = minf(_effects.get(kind, 0.0) + duration, cap)
	_apply_effects()


func _end_effect(kind: int) -> void:
	_effects.erase(kind)
	_apply_effects()


## Sets everything a power-up can change on the marble from what is running
## now. Derived from scratch each time rather than added and removed, so two
## effects ending in either order can never leave a value stuck.
func _apply_effects() -> void:
	var has := func(kind: PowerUps.Kind) -> bool: return _effects.has(kind)
	var heavy: bool = has.call(PowerUps.Kind.HEAVY)
	_gravity = _base_gravity * (heavy_gravity if heavy else 1.0)
	_marble.gravity_scale = _gravity
	_show_plane(has.call(PowerUps.Kind.PLANE))
	_marble.jump_speed = _marble_jump_speed * (
		super_jump_scale if has.call(PowerUps.Kind.SUPER_JUMP) else 1.0) * (
		heavy_jump if heavy else 1.0)
	var pace := _speed_cheat * (boost_scale if has.call(PowerUps.Kind.BOOST) else 1.0) * (
		slow_scale if has.call(PowerUps.Kind.SLOW) else 1.0)
	_marble.steer_flipped = has.call(PowerUps.Kind.DIZZY)
	_marble.sure_footed = has.call(PowerUps.Kind.GRIP)
	_set_lit(not _level.dark or has.call(PowerUps.Kind.FLARE))
	_marble.max_speed = _marble_max_speed * pace
	_marble.roll_torque = _marble_roll_torque * pace
	_marble.set_shielded(has.call(PowerUps.Kind.SHIELD))
	var air_jumps := 99 if _endless_air_jumps else (
		1 if has.call(PowerUps.Kind.DOUBLE_JUMP) else 0)
	# Only on a change: setting it refills the jump, which would otherwise
	# hand out a free one every time some other effect started or ended.
	if _marble.air_jumps != air_jumps:
		_marble.air_jumps = air_jumps
	_hud.set_environment(_environment_tags())


## Standing conditions of the level, for the HUD: things that are true the
## whole way through rather than for a few seconds.
func _environment_tags() -> PackedStringArray:
	var tags := PackedStringArray()
	if _base_gravity < 0.99:
		tags.append("LOW GRAVITY")
	elif _base_gravity > 1.01:
		tags.append("HIGH GRAVITY")
	if _level.wind != Vector3.ZERO:
		tags.append("WIND")
	if _level.dark:
		tags.append("DARK")
	if _builder.has_water:
		tags.append("WATER")
	if _speed_cheat > 1.0:
		tags.append("FAST")
	return tags


func _tick_effects(delta: float) -> void:
	# keys() returns a copy, so erasing inside the loop is safe.
	for kind: int in _effects.keys():
		_effects[kind] -= delta
		if _effects[kind] <= 0.0:
			_end_effect(kind)
			Audio.play(&"power_down", -8.0)


func _clear_effects() -> void:
	for kind: int in _effects.keys():
		_end_effect(kind)


func _pull_gems(delta: float) -> void:
	var target := _marble.global_position - Vector3.UP * Gem.HOVER
	for gem in _builder.gems:
		if gem.taken:
			continue
		var offset := target - gem.global_position
		if offset.length() < magnet_radius:
			gem.global_position += offset.limit_length(magnet_pull * delta)


## Shows or hides the plane over the marble.
func _show_plane(out: bool) -> void:
	if _wing == null:
		if not out:
			return
		var color := PowerUps.color(PowerUps.Kind.PLANE)
		_wing = PowerUpPickup.build_plane(Mats.glow(color, 0.5), Mats.glow(Color.WHITE, 0.4))
		_wing.scale = Vector3.ONE * 1.6
		add_child(_wing)
	_wing.visible = out


# --- Night and wind -----------------------------------------------------------


## Puts the level in the dark and gives the marble a light of its own.
func _build_night() -> void:
	_lamp = OmniLight3D.new()
	_lamp.light_color = Color(1.0, 0.93, 0.8)
	_lamp.light_energy = 2.4
	_lamp.omni_range = 13.0
	_lamp.omni_attenuation = 1.3
	# Held above the marble, not inside it: a light at the centre of a ball
	# lights everything but the ball.
	add_child(_lamp)
	_lit = true
	_set_lit(false, 0.0)


## Fades the world between night and lit. A flare is daylight for a while.
func _set_lit(lit: bool, seconds: float = 0.6) -> void:
	if lit == _lit or _lamp == null:
		return
	_lit = lit
	var environment := _world.environment
	var level := 1.0 if lit else 0.0
	if _light_tween != null:
		_light_tween.kill()
	if seconds <= 0.0:
		_sun.light_energy = lerpf(0.04, 0.75, level)
		environment.ambient_light_energy = lerpf(0.18, 1.0, level)
		environment.background_energy_multiplier = lerpf(0.16, 0.8, level)
		environment.fog_light_energy = lerpf(0.12, 0.8, level)
		return
	_light_tween = create_tween().set_parallel()
	_light_tween.tween_property(_sun, ^"light_energy", lerpf(0.04, 0.75, level), seconds)
	_light_tween.tween_property(environment, ^"ambient_light_energy",
		lerpf(0.18, 1.0, level), seconds)
	_light_tween.tween_property(environment, ^"background_energy_multiplier",
		lerpf(0.16, 0.8, level), seconds)
	_light_tween.tween_property(environment, ^"fog_light_energy", lerpf(0.12, 0.8, level), seconds)


## Streaks of air blowing past the marble, so the wind can be seen.
func _build_wind() -> void:
	var streaks := CPUParticles3D.new()
	streaks.amount = 36
	streaks.lifetime = 1.3
	streaks.emission_shape = CPUParticles3D.EMISSION_SHAPE_BOX
	streaks.emission_box_extents = Vector3(9.0, 3.0, 9.0)
	streaks.direction = _level.wind.normalized()
	streaks.spread = 3.0
	streaks.gravity = Vector3.ZERO
	streaks.initial_velocity_min = 13.0
	streaks.initial_velocity_max = 17.0
	streaks.particle_flag_align_y = true
	var streak := BoxMesh.new()
	streak.size = Vector3(0.04, 1.4, 0.04)
	streak.material = Mats.ghost(Color(0.9, 0.96, 1.0), 0.22)
	streaks.mesh = streak
	# Top level: the streaks blow through the world, not along with the marble.
	streaks.top_level = true
	add_child(streaks)
	_wind_streaks = streaks


# --- Visual accents -----------------------------------------------------------


## A faint additive shell over the marble, tinted per biome. Purely cosmetic:
## no collision shape, and the skin's own material is left untouched.
func _build_marble_sheen() -> void:
	var biome := _level.biome
	if biome.sheen_color.a <= 0.0:
		return
	var sphere := SphereMesh.new()
	sphere.radius = 0.54
	sphere.height = 1.08
	sphere.radial_segments = 24
	sphere.rings = 12
	var shell := Mats.mesh(sphere, Mats.ghost(biome.sheen_color, biome.sheen_alpha))
	shell.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	_marble.add_child(shell)


## VFX v2: grounds the marble. A soft contact-shadow blob on the track under
## it (only while it is on the ground) plus a faint additive halo that reads
## as light caught inside the glass. Both are shared-kit quads: no new meshes,
## no lights, no particles. The blob is small and tight — a wide soft disc
## reads as a puddle, not a shadow.
func _build_marble_ground_fx() -> void:
	_marble_shadow = GlowFx.blob_shadow_3d(0.9, 0.55)
	add_child(_marble_shadow)
	_marble_halo = GlowFx.halo3d(Vector3.ZERO, Color(0.55, 0.8, 1.0, 0.16), 1.5)
	add_child(_marble_halo)


## Small sparkles trailing a fast-rolling marble, tinted by the biome accent.
## One low-count system (20 particles), off unless the marble rolls fast.
func _build_trail_sparkles() -> void:
	var biome := _level.biome
	if not biome.accent_on:
		return
	var sparkles := CPUParticles3D.new()
	sparkles.amount = 20
	sparkles.lifetime = 0.45
	sparkles.emission_shape = CPUParticles3D.EMISSION_SHAPE_SPHERE
	sparkles.emission_sphere_radius = 0.45
	sparkles.direction = Vector3.UP
	sparkles.spread = 60.0
	sparkles.gravity = Vector3(0.0, -4.0, 0.0)
	sparkles.initial_velocity_min = 0.6
	sparkles.initial_velocity_max = 1.8
	sparkles.scale_amount_min = 0.5
	sparkles.scale_amount_max = 1.0
	var quad := QuadMesh.new()
	quad.size = Vector2(0.08, 0.08)
	sparkles.mesh = quad
	sparkles.material_override = Mats.ghost(biome.accent_color,
		clampf(0.25 + biome.accent_energy * 0.2, 0.0, 0.6))
	# Top level: sparkles are emitted in world space and stay behind as the
	# marble rolls on.
	sparkles.top_level = true
	sparkles.emitting = false
	add_child(sparkles)
	_sparkles = sparkles


# --- Cheats -----------------------------------------------------------------


func _on_cheat_entered(code: StringName) -> void:
	if _finished:
		return
	if Cheats.voids_run(code):
		_cheated = true
		_hud.mark_cheated()
	_hud.show_banner("CHEAT ACTIVATED", 0.9, Color(1.0, 0.85, 0.3))
	_hud.show_tip(Cheats.CODES[code])
	Audio.play(&"unlock", -2.0, 0.0, 1.2)
	match code:
		&"MOONBOOTS":
			_base_gravity = 0.35
		&"BUBBLE":
			_start_effect(PowerUps.Kind.SHIELD, 60.0)
		&"SKYHOOK":
			_endless_air_jumps = true
		&"ZOOMZOOM":
			_speed_cheat = 1.6
		&"TICKTOCK":
			_start_effect(PowerUps.Kind.STOPWATCH, 60.0)
		&"ALLGEMS":
			for gem in _builder.gems:
				if not gem.taken:
					gem.collect()
		&"SKELETONKEY":
			_keys += 3
			_hud.set_keys(_keys)
		&"BOWLING":
			for enemy in _builder.enemies:
				enemy.defeat()
		&"TOOLKIT":
			for kind: PowerUps.Kind in PowerUps.Kind.values():
				if not PowerUps.is_ailment(kind):
					_start_effect(kind)
		&"GOLDMINE":
			GameState.gems += 500
			GameState.save_progress()
		&"ALLACCESS":
			GameState.unlock_all()
	_apply_effects()


# --- Feel -------------------------------------------------------------------


func _on_marble_jumped() -> void:
	Audio.play(&"jump", -6.0, 0.05)


func _on_marble_landed(impact: float) -> void:
	if impact < 3.0:
		return
	_camera.add_trauma(clampf(impact / 40.0, 0.05, 0.45))
	Audio.play(&"land", clampf(-14.0 + impact, -14.0, -2.0), 0.05)
	# Dust at the feet, sized by the hit. Without it a landing is only felt
	# through the camera shake, and on a phone there is no camera shake to feel.
	_fx.puff(_marble.global_position - Vector3.UP * Marble.RADIUS,
			Color(0.78, 0.8, 0.86))
	if impact > 12.0:
		_fx.ring(_marble.global_position - Vector3.UP * Marble.RADIUS,
				Color(0.85, 0.9, 1.0), clampf(impact / 24.0, 0.5, 1.4))
