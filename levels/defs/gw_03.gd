extends LevelDef
## Generated (Glassworks 3/48, tier 0): turntable, zigzag, bumper_alley.


func _init() -> void:
	id = &"gw_03"
	title = "Shard Turntable"
	hint = "The floor turns under you. Zigzag onward. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 18.4
	silver_time = 29.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.turntable(2.4, 0.7)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(2)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2)
	t.run(4, 1)
	t.run(3, 1)
	t.bumpers(3)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.finish()
	b.scenery(9)
