extends LevelDef
## Generated (Glassworks 9/48, tier 0): gap_hop, bounce_gap, bumper_alley.


func _init() -> void:
	id = &"gw_09"
	title = "Shard Leap"
	hint = "Mind the gaps. Bounce up, jump the gap. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 16
	silver_time = 25.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(5, 1)
	t.secret_below(-1)
	t.run(3, 1)
	t.bounce(2)
	t.gap(2.5)
	t.run(5, 1)
	t.run(3, 1)
	t.bumpers(3)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.finish()
	b.scenery(15)
