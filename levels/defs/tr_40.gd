extends LevelDef
## Generated (Tidal Reef 40/48, tier 2): run, bounce_up, zigzag, drop_run, ferry_pair.


func _init() -> void:
	id = &"tr_40"
	title = "Spray Zigzag"
	hint = "A clean roll. Zigzag onward. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 36
	silver_time = 57.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(12, 2)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3046)
