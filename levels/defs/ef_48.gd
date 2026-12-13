extends LevelDef
## Generated (Ember Foundry 48/48, tier 2): belt_crumble, beam_narrow, bridge_race, step_climb, bumper_alley.


func _init() -> void:
	id = &"ef_48"
	title = "Slag Beam"
	hint = "The belt feeds the crumble. Beat the bridge timer. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 35
	silver_time = 56


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(14, 1)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.secret_side(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2054)
