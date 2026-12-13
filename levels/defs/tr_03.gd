extends LevelDef
## Generated (Tidal Reef 3/36, tier 1): gap_hop, bounce_up, bridge_build, reef_cannon.


func _init() -> void:
	id = &"tr_03"
	title = "Kelp Leap"
	hint = "Mind the gaps. The button builds the bridge. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21
	silver_time = 33.6
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.finish()
	b.scenery(3009)
