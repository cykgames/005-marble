extends LevelDef
## Generated (Tidal Reef 9/36, tier 1): drop_run, turn_loop, ferry_pair, zigzag.


func _init() -> void:
	id = &"tr_09"
	title = "Kelp Descent"
	hint = "Roll off the edges. Two ferries, no hurry. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 33.6
	silver_time = 53.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(6, 7.0)
	t.run(4, 1)
	t.mover(6, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.secret_side(1)
	t.finish()
	b.scenery(3015)
