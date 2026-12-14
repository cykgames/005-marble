extends LevelDef
## Generated (Aurora Veil 2/48, tier 2): patrol_run, zigzag, ferry, crumble_cross, laser_mover.


func _init() -> void:
	id = &"av_02"
	title = "Polar Watch"
	hint = "Dodge the patrol. The platform will not wait. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 42.5
	silver_time = 68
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
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4008)
