class_name GameCamera
extends Camera3D
## Orbit camera that follows the marble.
##
## The view decides what "forward" means, so the camera owns the heading and
## hands it to the marble every frame. It can be turned with the keys or the
## gamepad right stick, and when left alone it drifts round behind the direction
## of travel so the game is fully playable without touching the camera at all.
## Mouse look was removed for the touch build (no pointer capture on mobile).

@export_group("Orbit")
@export var distance: float = 6.5
@export var focus_height: float = 0.7
@export_range(-80.0, 10.0, 1.0, "radians_as_degrees") var pitch: float = deg_to_rad(-22.0)
## Radians per second while a camera key is held.
@export var key_turn_speed: float = 2.4

@export_group("Auto follow")
## Lets the view drift round behind the marble on its own.
@export var auto_follow: bool = true
## How eagerly the view swings behind the marble. Deliberately lazy: a camera
## that snaps to the velocity makes a sideways roll spiral.
## 2026-12-12 difficulty easing: 1.5 -> 2.2. A lagging camera makes the player
## steer into a wall they cannot see yet; snappier follow = fewer cheap falls.
@export var follow_rate: float = 2.2
## Seconds after a manual turn before auto follow resumes.
@export var manual_hold: float = 0.9
## Travel more than this far off the view axis is left alone, so rolling back
## toward the camera does not spin the world round.
## 2026-12-12 difficulty easing: 110 -> 130 deg. A wider cone keeps the marble
## in view through turns instead of letting it slip out and off an edge.
@export_range(0.0, 180.0, 1.0, "radians_as_degrees") var follow_cone: float = deg_to_rad(130.0)
## Cap on how fast auto-follow may swing the view (rad/s). A 130 deg cone with
## follow_rate 2.2 can snap ~287 deg/s -- enough to induce motion sickness on a
## phone. ~2.0 rad/s (~115 deg/s) keeps the swing comfortable while still
## catching the marble through turns.
const MAX_FOLLOW_YAW_RATE := 2.0

@export_group("Feel")
## Portrait pass: the phone screen is tall and narrow, so a 70 deg vertical FOV
## only left ~36 deg of horizontal view - corners appeared far too late. 88 deg
## buys ~48 deg horizontally (turn anticipation) at the cost of a mild
## wide-angle look.
@export var base_fov: float = 88.0
@export var speed_fov: float = 14.0
@export var max_shake := Vector3(0.35, 0.25, 0.12)
@export var shake_decay: float = 2.6
@export var shake_frequency: float = 26.0

## Closest the camera will be pushed in, and the gap it keeps from a wall.
const MIN_DISTANCE := 1.2
const WALL_GAP := 0.3

var yaw: float = 0.0
var target: Marble = null

## Touch orbit (2026-12-17): a finger outside the joystick quadrant orbits the
## view. Horizontal drag yaws; the view defines the marble's forward
## (steer_yaw), so this is also how touch players steer the camera. Vertical
## drag tilts within the exported pitch range. TouchControls routes touches
## here; joystick-quadrant presses never reach the orbit (first finger wins).
const ORBIT_YAW_SENS := 0.28   # deg of yaw per px of horizontal drag
const ORBIT_PITCH_SENS := 0.20 # deg of pitch per px of vertical drag
const ORBIT_PITCH_MIN_DEG := -80.0
const ORBIT_PITCH_MAX_DEG := 10.0
var orbit_pitch_offset := 0.0  # deg, added to the exported pitch
var _orbit_touch := -1

var _focus := Vector3.ZERO
var _distance_now: float = 6.5
var _manual_cooldown: float = 0.0
var _trauma: float = 0.0
var _time: float = 0.0
var _noise := FastNoiseLite.new()


func _ready() -> void:
	# The camera is placed by hand every rendered frame from an already
	# interpolated target, so interpolating it again would only add lag.
	physics_interpolation_mode = Node.PHYSICS_INTERPOLATION_MODE_OFF
	_noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	_noise.frequency = 1.0


## Starts following [param marble], looking along [param heading].
func follow(marble: Marble, heading: float) -> void:
	target = marble
	yaw = heading
	_focus = marble.global_position
	_place(0.0)


## Adds to the shake, clamped so repeated hits cannot stack into nausea.
func add_trauma(amount: float) -> void:
	_trauma = clampf(_trauma + amount, 0.0, 1.0)


## Jumps the view to the target, for respawns.
func snap() -> void:
	if target != null:
		_focus = target.global_position


## True if a press at screen point p may start an orbit: anywhere except the
## bottom-left joystick quadrant (the stick owns 1/4 of the screen), and no
## finger already owns the orbit (first finger wins).
func orbit_can_start(p: Vector2, viewport_w: float, viewport_h: float) -> bool:
	var in_joy_quadrant := p.x < viewport_w * 0.5 and p.y > viewport_h * 0.5
	return _orbit_touch == -1 and not in_joy_quadrant


func orbit_press(index: int) -> void:
	_orbit_touch = index


func orbit_release() -> void:
	_orbit_touch = -1


## Force-release any orbit finger (called on pause, like the stick drop).
func force_release() -> void:
	_orbit_touch = -1


## One drag step. dy > 0 (finger down) tilts the view toward the ground; the
## final pitch stays inside the exported range so the camera never dips under
## the floor or flips over the top. A manual orbit also holds off auto-follow
## briefly so the two never fight.
func orbit_drag(dx: float, dy: float) -> void:
	yaw += dx * deg_to_rad(ORBIT_YAW_SENS)
	var pitch_deg := rad_to_deg(pitch)
	orbit_pitch_offset = clampf(orbit_pitch_offset - dy * ORBIT_PITCH_SENS,
		ORBIT_PITCH_MIN_DEG - pitch_deg, ORBIT_PITCH_MAX_DEG - pitch_deg)
	_manual_cooldown = manual_hold


func _process(delta: float) -> void:
	if target == null:
		return
	_time += delta
	_trauma = maxf(0.0, _trauma - shake_decay * delta)

	var turn := Input.get_axis(&"camera_left", &"camera_right")
	if absf(turn) > 0.01:
		yaw -= turn * key_turn_speed * delta
		_manual_cooldown = manual_hold
	_manual_cooldown = maxf(0.0, _manual_cooldown - delta)
	_auto_follow(delta)

	var goal := target.get_global_transform_interpolated().origin
	_focus = _focus.lerp(goal, 1.0 - exp(-14.0 * delta))
	target.steer_yaw = yaw
	_place(delta)


## How far back the camera can sit before something solid gets in the way.
## Without this a marble at the foot of a cliff is watched from inside the cliff.
func _clear_distance(pivot: Vector3, back: Vector3) -> float:
	var query := PhysicsRayQueryParameters3D.create(pivot, pivot + back * (distance + WALL_GAP), 1)
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	var wanted := distance
	if not hit.is_empty():
		wanted = maxf(MIN_DISTANCE, pivot.distance_to(hit.position) - WALL_GAP)
	# Pull in at once, ease back out, so the view never pops through a wall.
	_distance_now = wanted if wanted < _distance_now else lerpf(_distance_now, wanted, 0.08)
	return _distance_now


func _auto_follow(delta: float) -> void:
	if not auto_follow or _manual_cooldown > 0.0:
		return
	# 2026-12-23 feel pass v2: while the player is holding a direction the view
	# holds still. steer_yaw is the view, so a swinging camera rotates "where
	# the thumb points" under the thumb itself and bends a straight roll into
	# an arc that ends in the gap. The swing catches up as soon as the stick
	# is released.
	if target.is_steering():
		return
	var velocity := target.linear_velocity
	velocity.y = 0.0
	var speed := velocity.length()
	if speed < 2.5:
		return
	var heading := atan2(-velocity.x, -velocity.z)
	var difference := wrapf(heading - yaw, -PI, PI)
	if absf(difference) > follow_cone:
		return
	var step := difference * minf(1.0, follow_rate * delta) * clampf(speed / 8.0, 0.0, 1.0)
	yaw += clampf(step, -MAX_FOLLOW_YAW_RATE * delta, MAX_FOLLOW_YAW_RATE * delta)


func _place(delta: float) -> void:
	var orbit := Basis.from_euler(Vector3(pitch + deg_to_rad(orbit_pitch_offset), yaw, 0.0))
	var pivot := _focus + Vector3.UP * focus_height
	global_transform = Transform3D(orbit, pivot + orbit.z * _clear_distance(pivot, orbit.z))

	var speed := target.linear_velocity.length()
	var wanted_fov := base_fov + speed_fov * clampf(speed / 22.0, 0.0, 1.0)
	fov = lerpf(fov, wanted_fov, clampf(4.0 * delta, 0.0, 1.0))

	if _trauma <= 0.0:
		return
	# Squared so the falloff is felt rather than linear.
	var shake := _trauma * _trauma
	var t := _time * shake_frequency
	translate_object_local(Vector3(
		max_shake.x * shake * _noise.get_noise_2d(t, 0.0),
		max_shake.y * shake * _noise.get_noise_2d(0.0, t),
		max_shake.z * shake * _noise.get_noise_2d(t, t)))
