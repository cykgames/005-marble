extends LevelDef
## Generated (Ember Foundry 34/48, tier 2): gap_hop, beam_narrow, sentry_run, belt_crumble, bumper_alley.


func _init() -> void:
	id = &"ef_34"
	title = "Bellows Leap"
	hint = "Mind the gaps. The sentry shoots on a timer. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 27.9
	silver_time = 44.6
	gravity_scale = 1.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2040)
