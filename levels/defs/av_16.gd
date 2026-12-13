extends LevelDef
## Generated (Aurora Veil 16/36, tier 2): zigzag, patrol_run, run, sentry_run, crumble_cross.


func _init() -> void:
	id = &"av_16"
	title = "Aurora Watch"
	hint = "Zigzag onward. A clean roll. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 22.4
	silver_time = 35.8
	dark = true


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
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.checkpoint()
	t.run(8, 2)
	t.tip("A clean roll")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4022)
