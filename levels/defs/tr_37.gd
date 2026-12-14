extends LevelDef
## Generated (Tidal Reef 37/48, tier 2): zigzag, jet_run, run, fan_bridge, step_climb.


func _init() -> void:
	id = &"tr_37"
	title = "Tide Zigzag"
	hint = "Zigzag onward. A clean roll. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 29.6
	silver_time = 47.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.run(3, 1)
	t.jet(14, 10)
	t.run(4, 1)
	t.checkpoint()
	t.run(12, 1)
	t.tip("A clean roll")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3043)
