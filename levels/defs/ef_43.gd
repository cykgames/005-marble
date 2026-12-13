extends LevelDef
## Generated (Ember Foundry 43/48, tier 2): step_climb, belt_fight, bumper_alley, laser_field, turn_loop.


func _init() -> void:
	id = &"ef_43"
	title = "Cinder Bumpers"
	hint = "Climb as you go. The bumpers scatter you. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 31.2
	silver_time = 49.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2049)
