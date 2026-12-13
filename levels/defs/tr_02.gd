extends LevelDef
## Generated (Tidal Reef 2/36, tier 1): turn_loop, fan_bridge, run, reef_cannon.


func _init() -> void:
	id = &"tr_02"
	title = "Coral Loop"
	hint = "Follow the turns. A clean roll. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 26.6
	silver_time = 42.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(3, 1)
	t.fan(3)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 1)
	t.tip("A clean roll")
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.finish()
	b.scenery(3008)
