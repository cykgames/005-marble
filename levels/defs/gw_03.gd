extends LevelDef
## Generated (Glassworks 3/36, tier 0): zigzag, bumper_alley, bounce_gap.


func _init() -> void:
	id = &"gw_03"
	title = "Shard Zigzag"
	hint = "Zigzag onward. The bumpers scatter you. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 17.5
	silver_time = 28


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2)
	t.run(4, 1)
	t.run(3, 1)
	t.bumpers(3)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(2)
	t.gap(2.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.finish()
	b.scenery(9)
