extends LevelDef
## Generated (Tidal Reef 12/48, tier 1): ferry_pair, bridge_build, step_climb, zigzag.


func _init() -> void:
	id = &"tr_12"
	title = "Pearl Ferries"
	hint = "Two ferries, no hurry. Climb as you go. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 35.4
	silver_time = 56.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(6, 7.0)
	t.run(4, 1)
	t.mover(6, 7.0)
	t.run(5, 1)
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(3018)
