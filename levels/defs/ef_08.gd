extends LevelDef
## Generated (Ember Foundry 8/48, tier 1): step_climb, bridge_race, sentry_run, belt_crumble.


func _init() -> void:
	id = &"ef_08"
	title = "Slag Steps"
	hint = "Climb as you go. The sentry shoots on a timer. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 27.2
	silver_time = 43.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.belt(8, false, 5)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.finish()
	b.scenery(2014)
