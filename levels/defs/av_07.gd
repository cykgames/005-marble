extends LevelDef
## Generated (Aurora Veil 7/48, tier 2): crumble_cross, veil_glide, turntable, zigzag, gap_hop.


func _init() -> void:
	id = &"av_07"
	title = "Aurora Crumble"
	hint = "The tiles will not hold. The floor turns under you. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26.6
	silver_time = 42.6
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.checkpoint()
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.tip("The floor turns under you")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4013)
