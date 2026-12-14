extends LevelDef
## Generated (Tidal Reef 28/48, tier 2): fan_bridge, reef_cannon, run, drop_run, zigzag.


func _init() -> void:
	id = &"tr_28"
	title = "Spray Fan"
	hint = "Fan up, bridge across. A clean roll. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 31
	silver_time = 49.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.checkpoint()
	t.run(8, 2)
	t.tip("A clean roll")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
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
	b.scenery(3034)
