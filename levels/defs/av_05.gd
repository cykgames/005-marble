extends LevelDef
## Generated (Aurora Veil 5/48, tier 2): veil_glide, laser_mover, run, turn_loop, sentry_run.


func _init() -> void:
	id = &"av_05"
	title = "Star Glide"
	hint = "Glide the long way down. A clean roll. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 31.3
	silver_time = 50.1
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 3)
	t.tip("A clean roll")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4011)
