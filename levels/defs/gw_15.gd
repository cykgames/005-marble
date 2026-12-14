extends LevelDef
## Generated (Glassworks 15/48, tier 1): zigzag, bridge_build, crumble_cross, ferry.


func _init() -> void:
	id = &"gw_15"
	title = "Shard Zigzag"
	hint = "Zigzag onward. The tiles will not hold. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 30.2
	silver_time = 48.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.secret_below(1)
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.finish()
	b.scenery(21)
