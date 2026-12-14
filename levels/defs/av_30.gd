extends LevelDef
## Generated (Aurora Veil 30/48, tier 2): sentry_run, turn_loop, laser_mover, run, zigzag.


func _init() -> void:
	id = &"av_30"
	title = "Aurora Watch"
	hint = "The sentry shoots on a timer. The lasers wait for no platform. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 32.3
	silver_time = 51.7
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.run(12, 3)
	t.tip("A clean roll")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4036)
