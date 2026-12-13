extends LevelDef
## Generated (Tidal Reef 35/36, tier 2): bridge_build, gap_hop, bounce_gap, fan_bridge, zigzag.


func _init() -> void:
	id = &"tr_35"
	title = "Harbor Bridge"
	hint = "The button builds the bridge. Bounce up, jump the gap. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 29
	silver_time = 46.4
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3041)
