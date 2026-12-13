extends LevelDef
## Generated (Ember Foundry 41/48, tier 2): belt_fight, bridge_race, crumble_cross, step_climb, sentry_run.


func _init() -> void:
	id = &"ef_41"
	title = "Iron Bridge"
	hint = "Roll back against the belt. The tiles will not hold. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 32.6
	silver_time = 52.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.secret_side(1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2047)
