extends LevelDef
## Generated (Glassworks 4/36, tier 0): gap_hop, ice_lane, laser_field.


func _init() -> void:
	id = &"gw_04"
	title = "Crystal Leap"
	hint = "Mind the gaps. Ice keeps your speed. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 19.1
	silver_time = 30.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(5, 1)
	t.ice(12, 1)
	t.run(3, 1)
	t.lasers(2, 5)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.finish()
	b.scenery(10)
