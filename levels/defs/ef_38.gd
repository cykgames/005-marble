extends LevelDef
## Generated (Ember Foundry 38/48, tier 2): laser_field, belt_crumble, zigzag, step_climb, slalom.


func _init() -> void:
	id = &"ef_38"
	title = "Slag Lasers"
	hint = "Wait for the dark. Zigzag onward. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 34.4
	silver_time = 55


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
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
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2044)
