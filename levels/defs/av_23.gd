extends LevelDef
## Generated (Aurora Veil 23/36, tier 2): crumble_cross, sentry_run, run, zigzag, dark_crumbles.


func _init() -> void:
	id = &"av_23"
	title = "Veil Crumble"
	hint = "The tiles will not hold. A clean roll. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 27.2
	silver_time = 43.5
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 3)
	t.tip("A clean roll")
	t.secret_guard(3.0, 3.6)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4029)
