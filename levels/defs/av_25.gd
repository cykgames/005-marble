extends LevelDef
## Generated (Aurora Veil 25/48, tier 2): crumble_cross, bridge_race, veil_glide, step_climb, ferry.


func _init() -> void:
	id = &"av_25"
	title = "Aurora Bridge"
	hint = "The tiles will not hold. Glide the long way down. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 37.8
	silver_time = 60.5
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.secret_side(-1)
	t.checkpoint()
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4031)
