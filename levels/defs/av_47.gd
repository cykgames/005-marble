extends LevelDef
## Generated (Aurora Veil 47/48, tier 2): dark_crumbles, bridge_race, beam_narrow, zigzag, veil_glide.


func _init() -> void:
	id = &"av_47"
	title = "Star Bridge"
	hint = "The dark hides the tiles. Stay on the beam. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 33.8
	silver_time = 54.1
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4053)
