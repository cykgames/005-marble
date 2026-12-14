extends LevelDef
## Generated (Tidal Reef 9/48, tier 1): drop_run, turn_loop, jet_run, zigzag.


func _init() -> void:
	id = &"tr_09"
	title = "Kelp Descent"
	hint = "Roll off the edges. The current pushes you along. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 20.2
	silver_time = 32.3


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
	t.jet(10, 8.5)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(3015)
