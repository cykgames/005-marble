extends LevelDef
## Generated (Glassworks 22/48, tier 1): slalom, gap_hop, ice_lane, beam_narrow.


func _init() -> void:
	id = &"gw_22"
	title = "Crystal Weave"
	hint = "Weave between the blocks. Ice keeps your speed. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 21.8
	silver_time = 34.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.ice(10, 2)
	t.tip("Ice keeps your speed")
	t.run(3, 1)
	t.beam(14, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(28)
