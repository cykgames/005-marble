extends LevelDef
## Generated (Aurora Veil 11/36, tier 2): laser_mover, laser_field, bridge_race, step_climb, sentry_run.


func _init() -> void:
	id = &"av_11"
	title = "Star Lasers"
	hint = "The lasers wait for no platform. Beat the bridge timer. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 41.1
	silver_time = 65.8
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4017)
