extends LevelDef
## Generated (Glassworks 22/36, tier 1): slalom, gap_hop, ice_lane, laser_field.


func _init() -> void:
	id = &"gw_22"
	title = "Crystal Weave"
	hint = "Weave between the blocks. Ice keeps your speed. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 25.6
	silver_time = 41


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.secret_side(-1)
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.ice(14, 1)
	t.tip("Ice keeps your speed")
	t.run(3, 1)
	t.lasers(3, 4.5)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(28)
