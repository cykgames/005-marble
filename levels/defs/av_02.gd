extends LevelDef
## Generated (Aurora Veil 2/36, tier 2): patrol_run, zigzag, step_climb, run, laser_mover.


func _init() -> void:
	id = &"av_02"
	title = "Polar Watch"
	hint = "Dodge the patrol. Climb as you go. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 31.5
	silver_time = 50.4
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(8, 2)
	t.tip("A clean roll")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.secret_side(-1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4008)
