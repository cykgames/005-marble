extends LevelDef
## Generated (Glassworks 13/48, tier 1): gap_hop, ferry, crumble_cross, beam_narrow.


func _init() -> void:
	id = &"gw_13"
	title = "Frost Leap"
	hint = "Mind the gaps. The tiles will not hold. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 28.4
	silver_time = 45.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.beam(14, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.finish()
	b.scenery(19)
