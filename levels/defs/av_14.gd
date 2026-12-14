extends LevelDef
## Generated (Aurora Veil 14/48, tier 2): dark_crumbles, crumble_cross, gap_hop, bounce_up, beam_narrow.


func _init() -> void:
	id = &"av_14"
	title = "Polar Crumble"
	hint = "The dark hides the tiles. Mind the gaps. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26.9
	silver_time = 43
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4020)
