extends LevelDef
## Generated (Tidal Reef 15/36, tier 2): belt_ride, drop_run, turn_loop, fan_bridge, fan_lift.


func _init() -> void:
	id = &"tr_15"
	title = "Kelp Fan"
	hint = "The belt carries you. Follow the turns. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 26
	silver_time = 41.6
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3021)
