extends LevelDef
## Generated (Aurora Veil 26/36, tier 2): zigzag, turn_loop, sentry_run, bridge_race, step_climb.


func _init() -> void:
	id = &"av_26"
	title = "Polar Zigzag"
	hint = "Zigzag onward. The sentry shoots on a timer. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 27.4
	silver_time = 43.8
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.secret_guard(3.0, 3.6)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4032)
