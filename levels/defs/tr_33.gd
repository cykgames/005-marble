extends LevelDef
## Generated (Tidal Reef 33/36, tier 2): run, bounce_up, bridge_build, fan_bridge, bounce_gap.


func _init() -> void:
	id = &"tr_33"
	title = "Spray Bridge"
	hint = "A clean roll. The button builds the bridge. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 25.7
	silver_time = 41.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(8, 3)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3039)
