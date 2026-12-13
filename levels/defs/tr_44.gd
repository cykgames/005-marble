extends LevelDef
## Generated (Tidal Reef 44/48, tier 2): bounce_up, turn_loop, gap_hop, fan_bridge, bridge_build.


func _init() -> void:
	id = &"tr_44"
	title = "Spray Loop"
	hint = "The pad throws you up. Mind the gaps. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 26.5
	silver_time = 42.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3050)
