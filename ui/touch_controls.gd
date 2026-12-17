class_name TouchControls
extends Control
## Anchored joystick (bottom-left quadrant), JUMP button, pause chip, and
## camera orbit routing.
##
## The bottom-left quadrant -- 1/4 of the screen at any resolution -- owns the
## joystick: a press there grabs the anchored disc, drag steers, release
## springs the knob home. Anywhere else (outside the quadrant, not on a
## button) a press orbits the camera: horizontal drag yaws the view, and the
## view defines the marble's forward, so this is also how touch players steer
## the camera. Same split as 001/002/006 (2026-12-14).
##
## Routing runs from _unhandled_input so presses that land on the JUMP or
## pause buttons are consumed by those buttons first and never steer or orbit.
## The disc STAYS near home -- it does not chase the finger (001's rule):
## within knob reach the knob tracks the finger 1:1; beyond reach the knob
## pins at the rim pointing at the finger (full magnitude, so steering still
## works when the thumb accidentally leaves the pad) and the disc leans toward
## the finger by at most MAX_DRIFT (a small offset, never roaming the screen).

const STICK_RADIUS := 165.0
const KNOB_RADIUS := 72.0
const KNOB_MAX := 108.0
## Effective grab radius = 1.5x the drawn disc: control works even when the
## finger is outside the graphic.
const GRAB_RADIUS := STICK_RADIUS * 1.5
## The disc may lean toward an outrunning thumb by at most this much.
const MAX_DRIFT := STICK_RADIUS * 0.30
const MOVE_ACTIONS: Array[StringName] = [
	&"move_left", &"move_right", &"move_forward", &"move_back"]
## Pause chip: the visible face stays small, but the real touch target is an
## invisible 166x166 button (140 device px at the 0.84375 portrait scale =
## 50dp at density 450). Same pattern as 001/002/006. It sits below the HUD
## level title + environment pill, which own the very top of the corner.
const PAUSE_HIT := 166.0
const PAUSE_HIT_TOP := 104.0
## Joystick home sits at the JUMP button centre height: the JUMP column is
## pinned 120 design units above the bottom and is 300 tall, so its centre is
## 270 above the bottom (same alignment rule as 001/002/006, 2026-12-14).
const JOY_HOME_FROM_BOTTOM := 270.0

var _stick_touch := -1
var _knob := Vector2.ZERO
var _center := Vector2.ZERO
var home_center := Vector2.ZERO
var _orbit_touch := -1
var _last_drag := Vector2.ZERO
var _pause_hit: Button
var _pause_face: Panel
var _camera: GameCamera


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	visible = DisplayServer.is_touchscreen_available()
	set_process_input(visible)
	set_process(visible)
	if not visible:
		return
	Ui.apply_phone_theme(self)
	var buttons := Ui.column(14)
	buttons.mouse_filter = Control.MOUSE_FILTER_PASS
	buttons.add_child(_action_button("JUMP", &"jump"))
	add_child(buttons)
	Ui.pin(buttons, Control.PRESET_BOTTOM_RIGHT, Vector2(30, 120))
	_build_pause_chip()
	_camera = get_tree().current_scene.get_node_or_null("Camera3D") as GameCamera
	_reanchor()


## Quadrant resize: re-anchor the disc near the bottom-left corner at the JUMP
## centre height. Godot 4.7 never calls the resized() virtual on Control --
## only NOTIFICATION_RESIZED fires -- so the re-anchor hooks _notification
## (the 001/002/006 lesson, 2026-12-14).
func _reanchor() -> void:
	if size.x <= 0.0 or size.y <= 0.0:
		return
	home_center = Vector2(minf(190.0, size.x * 0.45),
		maxf(size.y - JOY_HOME_FROM_BOTTOM, STICK_RADIUS + 20.0))
	if _stick_touch < 0:
		_center = home_center
	queue_redraw()


## The pause chip presses the same "pause" action as ESC/P, so the pause
## menu owns the paused state exactly as it does for the keyboard. Nothing
## here reaches into the menu.
func _build_pause_chip() -> void:
	_pause_hit = Button.new()
	_pause_hit.focus_mode = Control.FOCUS_NONE
	for sn: StringName in [&"normal", &"hover", &"pressed", &"focus", &"disabled"]:
		_pause_hit.add_theme_stylebox_override(sn, StyleBoxEmpty.new())
	_pause_hit.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	_pause_hit.offset_left = -PAUSE_HIT
	_pause_hit.offset_top = PAUSE_HIT_TOP
	_pause_hit.offset_right = 0.0
	_pause_hit.offset_bottom = PAUSE_HIT_TOP + PAUSE_HIT
	_pause_hit.pressed.connect(_on_pause_pressed)
	add_child(_pause_hit)
	_pause_face = Panel.new()
	_pause_face.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(0.07, 0.10, 0.16, 0.82)
	sb.border_color = Color(0.85, 0.92, 1.0, 0.5)
	sb.set_border_width_all(3)
	sb.set_corner_radius_all(20)
	_pause_face.add_theme_stylebox_override(&"panel", sb)
	_pause_face.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	# Offsets are relative to the hit button (which starts at PAUSE_HIT_TOP):
	# face lands at screen y 128..184, under the HUD title + environment pill.
	_pause_face.offset_left = -96.0
	_pause_face.offset_top = 24.0
	_pause_face.offset_right = -20.0
	_pause_face.offset_bottom = 80.0
	_pause_hit.add_child(_pause_face)
	var glyph := Icon.new(Icon.Kind.PAUSE, 30.0)
	glyph.set_anchors_preset(Control.PRESET_CENTER)
	glyph.offset_left = -15.0
	glyph.offset_right = 15.0
	glyph.offset_top = -15.0
	glyph.offset_bottom = 15.0
	_pause_face.add_child(glyph)
	_pause_hit.button_down.connect(func() -> void:
		_pause_face.modulate = Color(0.55, 0.85, 1.7))
	_pause_hit.button_up.connect(func() -> void:
		_pause_face.modulate = Color.WHITE)


func _on_pause_pressed() -> void:
	# Input.action_press only sets the polled state -- it does not emit an
	# event (verified headless on 4.7.2). The pause menu listens for the
	# event, so parse a real InputEventAction, the same path ESC/P take.
	var event := InputEventAction.new()
	event.action = &"pause"
	event.pressed = true
	Input.parse_input_event(event)


## While the tree is paused this node receives no input, so a stick finger
## lifted during the pause would never be heard and its move actions would
## stay pressed into the resume. Drop the stick, the jump and the orbit on
## the way in.
func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		_reanchor()
		return
	if what != NOTIFICATION_PAUSED:
		return
	_stick_touch = -1
	_knob = Vector2.ZERO
	_apply_stick()
	Input.action_release(&"jump")
	_orbit_touch = -1
	if _camera != null:
		_camera.force_release()
	queue_redraw()


## True if a press at screen point p should grab the stick: inside the
## bottom-left quadrant, or within the 1.5x effective radius of the disc.
func _can_grab_stick(p: Vector2) -> bool:
	var in_quadrant := p.x < size.x * 0.5 and p.y > size.y * 0.5
	return in_quadrant or p.distance_to(home_center) <= GRAB_RADIUS


## Anchored steering. Within knob reach the disc sits at home and the knob
## tracks the finger 1:1. Beyond reach the knob pins at the rim pointing at
## the finger (full magnitude -- control never drops when the thumb leaves
## the pad) and the disc leans toward the finger by at most MAX_DRIFT, staying
## near home instead of roaming after it.
func _steer(p: Vector2) -> void:
	var d := p - home_center
	var dist := d.length()
	if dist <= KNOB_MAX:
		_center = home_center
		_knob = d
	else:
		var dir := d / dist
		var drift := minf(dist - KNOB_MAX, MAX_DRIFT)
		_center = home_center + dir * drift
		_knob = dir * KNOB_MAX


## Routes touches: the bottom-left quadrant (or a grab near the disc) drives
## the stick; any other press orbits the camera. Runs from _unhandled_input
## so JUMP / pause button presses are consumed by those buttons first.
func _unhandled_input(event: InputEvent) -> void:
	var touch := event as InputEventScreenTouch
	if touch != null:
		if touch.pressed:
			if _stick_touch < 0 and _can_grab_stick(touch.position):
				_stick_touch = touch.index
				_steer(touch.position)
				_apply_stick()
			elif _orbit_touch < 0 and _camera != null \
					and _camera.orbit_can_start(touch.position, size.x, size.y):
				_orbit_touch = touch.index
				_last_drag = touch.position
				_camera.orbit_press(touch.index)
		elif touch.index == _stick_touch:
			_stick_touch = -1
			_knob = Vector2.ZERO
			_apply_stick()
		elif touch.index == _orbit_touch:
			_orbit_touch = -1
			_camera.orbit_release()
		queue_redraw()
		return
	var drag := event as InputEventScreenDrag
	if drag != null:
		if drag.index == _stick_touch:
			_steer(drag.position)
			_apply_stick()
			queue_redraw()
		elif drag.index == _orbit_touch and _camera != null:
			var step := drag.position - _last_drag
			_last_drag = drag.position
			_camera.orbit_drag(step.x, step.y)
		queue_redraw()


func _process(delta: float) -> void:
	if _stick_touch >= 0:
		return
	var moved := false
	if _knob.length() > 0.5:
		_knob = _knob.move_toward(Vector2.ZERO, delta * 900.0)
		moved = true
	elif _knob != Vector2.ZERO:
		_knob = Vector2.ZERO
		moved = true
	if _center.distance_to(home_center) > 0.5:
		_center = _center.move_toward(home_center, delta * 1200.0)
		moved = true
	elif _center != home_center:
		_center = home_center
		moved = true
	if moved:
		queue_redraw()


func _arrow(c: Vector2, dir: Vector2, col: Color) -> void:
	var tip := c + dir * (STICK_RADIUS - 26.0)
	var side := Vector2(-dir.y, dir.x)
	var pts := PackedVector2Array([
		tip,
		tip - dir * 22.0 + side * 16.0,
		tip - dir * 22.0 - side * 16.0,
	])
	draw_colored_polygon(pts, col)


func _draw() -> void:
	var c := _center
	var active := _stick_touch >= 0
	var base_a := 0.82 if active else 0.55
	var rim_a := 0.9 if active else 0.45
	# Deep navy disc + light rim (matches the HUD dark buttons).
	draw_circle(c, STICK_RADIUS, Color(0.07, 0.10, 0.16, base_a))
	draw_arc(c, STICK_RADIUS - 2.0, 0.0, TAU, 64, Color(0.85, 0.92, 1.0, rim_a), 4.0, true)
	# Travel guide ring.
	draw_arc(c, KNOB_MAX, 0.0, TAU, 48, Color(1, 1, 1, 0.10), 2.0, true)
	# Axis hints: all four directions are live in this game.
	_arrow(c, Vector2.RIGHT, Color(1, 1, 1, 0.85))
	_arrow(c, Vector2.LEFT, Color(1, 1, 1, 0.85))
	_arrow(c, Vector2.UP, Color(1, 1, 1, 0.85))
	_arrow(c, Vector2.DOWN, Color(1, 1, 1, 0.85))
	# Knob: electric blue while held, slate at rest.
	var kc := c + _knob
	var knob_col := Color(0.10, 0.34, 0.72, 0.95) if active else Color(0.16, 0.22, 0.34, 0.90)
	var knob_rim := 0.85 if active else 0.50
	draw_circle(kc, KNOB_RADIUS, knob_col)
	draw_arc(kc, KNOB_RADIUS - 2.0, 0.0, TAU, 48, Color(1, 1, 1, knob_rim), 3.0, true)
	draw_circle(kc - Vector2(18, 20), 14.0, Color(1, 1, 1, 0.18))


func _apply_stick() -> void:
	var value := _knob / KNOB_MAX
	var strengths := [maxf(0.0, -value.x), maxf(0.0, value.x), maxf(0.0, -value.y), maxf(0.0, value.y)]
	for index in MOVE_ACTIONS.size():
		if strengths[index] > 0.05:
			Input.action_press(MOVE_ACTIONS[index], strengths[index])
		else:
			Input.action_release(MOVE_ACTIONS[index])


func _action_button(text: String, action: StringName) -> Button:
	var button := Ui.button(text, 300.0)
	# Action-button sized, in the same league as 002's J (330 design units):
	# 300 * (1080 / 1280) = 253 device px = 90dp at density 450 (~17mm).
	# The old 168 gave 141.75px = 50.4dp -- the bare minimum touch target,
	# too small to mash comfortably in a jump-heavy game.
	button.custom_minimum_size.y = 300.0
	button.focus_mode = Control.FOCUS_NONE
	button.button_down.connect(Input.action_press.bind(action))
	button.button_up.connect(Input.action_release.bind(action))
	return button