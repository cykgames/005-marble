extends LevelDef
## Generated (Glassworks 21/36, tier 1): zigzag, gap_hop, laser_field, ferry.


func _init() -> void:
	id = &"gw_21"
	title = "Vapor Zigzag"
	hint = "Zigzag onward. Wait for the dark. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 30.6
	silver_time = 49


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.lasers(3, 4.5)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.finish()
	b.scenery(27)
