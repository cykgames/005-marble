extends LevelDef
## Generated (Ember Foundry 28/48, tier 2): sentry_run, slalom, belt_crumble, run, belt_fight.


func _init() -> void:
	id = &"ef_28"
	title = "Coal Belt"
	hint = "The sentry shoots on a timer. The belt feeds the crumble. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 31.2
	silver_time = 49.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(8, 1)
	t.tip("A clean roll")
	t.run(3, 1)
	t.belt(12, true, 6)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2034)
