extends LevelDef
## Generated (Ember Foundry 30/48, tier 2): beam_narrow, ferry, step_climb, run, sentry_run.


func _init() -> void:
	id = &"ef_30"
	title = "Cinder Beam"
	hint = "Stay on the beam. Climb as you go. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 27.6
	silver_time = 44.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(12, 2)
	t.tip("A clean roll")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2036)
