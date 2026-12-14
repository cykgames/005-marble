extends LevelDef
## Generated (Tidal Reef 4/48, tier 1): bounce_gap, step_climb, reef_cannon, fan_bridge.


func _init() -> void:
	id = &"tr_04"
	title = "Spray Bounce"
	hint = "Bounce up, jump the gap. Aim for the far ledge. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 26.6
	silver_time = 42.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.fan(3)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.finish()
	b.scenery(3010)
