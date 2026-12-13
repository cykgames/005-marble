extends LevelDef
## Generated (Tidal Reef 14/36, tier 2): turn_loop, gap_hop, fan_bridge, drop_run, bounce_up.


func _init() -> void:
	id = &"tr_14"
	title = "Kelp Loop"
	hint = "Follow the turns. Fan up, bridge across. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 25.5
	silver_time = 40.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3020)
