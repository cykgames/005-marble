extends LevelDef
## Generated (Tidal Reef 8/36, tier 1): step_climb, reef_cannon, gap_hop, fan_bridge.


func _init() -> void:
	id = &"tr_08"
	title = "Coral Steps"
	hint = "Climb as you go. Mind the gaps. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 27.4
	silver_time = 43.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.fan(3)
	t.bridge(12, 5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.finish()
	b.scenery(3014)
