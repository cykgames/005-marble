extends LevelDef
## Generated (Ember Foundry 40/48, tier 2): beam_narrow, crumble_cross, sentry_run, belt_fight, laser_field.


func _init() -> void:
	id = &"ef_40"
	title = "Bellows Beam"
	hint = "Stay on the beam. The sentry shoots on a timer. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 32
	silver_time = 51.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.belt(12, true, 6)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2046)
