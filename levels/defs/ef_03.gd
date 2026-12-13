extends LevelDef
## Generated (Ember Foundry 3/36, tier 1): bumper_alley, beam_narrow, belt_fight, crumble_cross.


func _init() -> void:
	id = &"ef_03"
	title = "Forge Bumpers"
	hint = "The bumpers scatter you. Roll back against the belt. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 27.8
	silver_time = 44.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bumpers(4)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(12, true, 5)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.secret_guard(3.0, 3.6)
	t.finish()
	b.scenery(2009)
