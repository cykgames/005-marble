extends LevelDef
## Generated (Tidal Reef 10/48, tier 1): drop_run, belt_ride, run, zigzag.


func _init() -> void:
	id = &"tr_10"
	title = "Spray Descent"
	hint = "Roll off the edges. A clean roll. Low water, long jumps."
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
	t.run(3, 1)
	t.belt(12, false, 5)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 3)
	t.tip("A clean roll")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.secret_below(1)
	t.finish()
	b.scenery(3016)
