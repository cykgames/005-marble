extends LevelDef
## Generated (Tidal Reef 37/48, tier 2): zigzag, fan_bridge, bounce_up, bounce_gap, step_climb.


func _init() -> void:
	id = &"tr_37"
	title = "Tide Zigzag"
	hint = "Zigzag onward. The pad throws you up. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 26.5
	silver_time = 42.4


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
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3043)
