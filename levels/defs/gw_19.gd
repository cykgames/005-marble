extends LevelDef
## Generated (Glassworks 19/48, tier 1): turntable, bounce_up, beam_narrow, bumper_alley.


func _init() -> void:
	id = &"gw_19"
	title = "Frost Turntable"
	hint = "The floor turns under you. Stay on the beam. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 20.4
	silver_time = 32.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.turntable(2.6, 0.9)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.bumpers(4)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.finish()
	b.scenery(25)
