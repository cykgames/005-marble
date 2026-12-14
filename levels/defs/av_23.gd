extends LevelDef
## Generated (Aurora Veil 23/48, tier 2): crumble_cross, sentry_run, dark_crumbles, veil_glide, zigzag.


func _init() -> void:
	id = &"av_23"
	title = "Star Crumble"
	hint = "The tiles will not hold. The dark hides the tiles. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 28.8
	silver_time = 46.1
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
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4029)
