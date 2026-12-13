extends LevelDef
## Generated (Tidal Reef 38/48, tier 2): bounce_up, run, bridge_build, gap_hop, mud_pit.


func _init() -> void:
	id = &"tr_38"
	title = "Coral Bridge"
	hint = "The pad throws you up. The button builds the bridge. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 22.7
	silver_time = 36.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(8, 2)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3044)
