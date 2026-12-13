extends LevelDef
## Generated (Tidal Reef 10/36, tier 1): drop_run, belt_ride, bounce_up, zigzag.


func _init() -> void:
	id = &"tr_10"
	title = "Spray Descent"
	hint = "Roll off the edges. The pad throws you up. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 19.6
	silver_time = 31.4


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
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(3016)
