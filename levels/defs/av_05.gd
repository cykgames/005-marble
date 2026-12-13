extends LevelDef
## Generated (Aurora Veil 5/36, tier 2): veil_glide, laser_mover, patrol_run, turn_loop, sentry_run.


func _init() -> void:
	id = &"av_05"
	title = "Star Watch"
	hint = "Glide the long way down. Dodge the patrol. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 30.9
	silver_time = 49.4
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
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4011)
