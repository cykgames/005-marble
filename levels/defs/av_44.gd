extends LevelDef
## Generated (Aurora Veil 44/48, tier 2): gap_hop, run, turn_loop, beam_narrow, dark_crumbles.


func _init() -> void:
	id = &"av_44"
	title = "Veil Leap"
	hint = "Mind the gaps. Follow the turns. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 23.7
	silver_time = 37.9
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(8, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4050)
