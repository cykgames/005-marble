extends LevelDef
## Generated (Tidal Reef 1/36, tier 1): ferry_pair, fan_bridge, zigzag, step_climb.


func _init() -> void:
	id = &"tr_01"
	title = "Tide Ferries"
	hint = "Two ferries, no hurry. Zigzag onward. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 39.6
	silver_time = 63.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(6, 7.0)
	t.run(4, 1)
	t.mover(6, 7.0)
	t.run(5, 1)
	t.run(3, 1)
	t.fan(3)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.secret_guard(3.0, 3.6)
	t.finish()
	b.scenery(3007)
