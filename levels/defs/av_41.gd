extends LevelDef
## Generated (Aurora Veil 41/48, tier 2): bounce_up, zigzag, laser_mover, veil_glide, dark_crumbles.


func _init() -> void:
	id = &"av_41"
	title = "Star Bounce"
	hint = "The pad throws you up. The lasers wait for no platform. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 36.9
	silver_time = 59
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.secret_side(-1)
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4047)
