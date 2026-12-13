extends LevelDef
## Generated (Ember Foundry 11/36, tier 1): step_climb, sentry_run, slalom, crumble_cross.


func _init() -> void:
	id = &"ef_11"
	title = "Iron Steps"
	hint = "Climb as you go. Weave between the blocks. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 22.2
	silver_time = 35.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.finish()
	b.scenery(2017)
