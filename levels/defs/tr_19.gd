extends LevelDef
## Generated (Tidal Reef 19/36, tier 2): turn_loop, run, step_climb, fan_bridge, reef_cannon.


func _init() -> void:
	id = &"tr_19"
	title = "Tide Loop"
	hint = "Follow the turns. Climb as you go. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 29.2
	silver_time = 46.7
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(8, 2)
	t.checkpoint()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3025)
