extends LevelDef
## Generated (Ember Foundry 13/48, tier 2): step_climb, zigzag, slalom, bumper_alley, crumble_cross.


func _init() -> void:
	id = &"ef_13"
	title = "Cinder Steps"
	hint = "Climb as you go. Weave between the blocks. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 31.8
	silver_time = 50.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2019)
