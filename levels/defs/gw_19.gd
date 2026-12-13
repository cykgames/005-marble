extends LevelDef
## Generated (Glassworks 19/36, tier 1): bounce_up, beam_narrow, bumper_alley, zigzag.


func _init() -> void:
	id = &"gw_19"
	title = "Frost Bounce"
	hint = "The pad throws you up. The bumpers scatter you. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 21.6
	silver_time = 34.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.secret_guard(3.0, 3.6)
	t.checkpoint()
	t.run(3, 1)
	t.bumpers(4)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(25)
