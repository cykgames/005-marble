extends LevelDef
## Generated (Aurora Veil 33/48, tier 2): sentry_run, laser_field, run, step_climb, laser_mover.


func _init() -> void:
	id = &"av_33"
	title = "Comet Steps"
	hint = "The sentry shoots on a timer. A clean roll. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 34.3
	silver_time = 54.9
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.secret_below(1)
	t.checkpoint()
	t.run(10, 2)
	t.tip("A clean roll")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4039)
