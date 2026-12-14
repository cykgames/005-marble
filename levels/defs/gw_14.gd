extends LevelDef
## Generated (Glassworks 14/48, tier 1): bumper_alley, bounce_up, ramp_climb, beam_narrow.


func _init() -> void:
	id = &"gw_14"
	title = "Mirror Bumpers"
	hint = "The bumpers scatter you. Take the slope. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 20.6
	silver_time = 33


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bumpers(4)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.ramp(8, 2.5)
	t.run(4, 1)
	t.tip("Take the slope")
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(20)
