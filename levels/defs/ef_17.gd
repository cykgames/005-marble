extends LevelDef
## Generated (Ember Foundry 17/36, tier 2): step_climb, belt_crumble, zigzag, run, bumper_alley.


func _init() -> void:
	id = &"ef_17"
	title = "Coal Steps"
	hint = "Climb as you go. Zigzag onward. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 28
	silver_time = 44.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.secret_side(1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(8, 2)
	t.tip("A clean roll")
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2023)
