extends LevelDef
## Generated (Ember Foundry 33/36, tier 2): belt_fight, beam_narrow, step_climb, belt_crumble, crumble_cross.


func _init() -> void:
	id = &"ef_33"
	title = "Cinder Belt"
	hint = "Roll back against the belt. Climb as you go. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 31.8
	silver_time = 50.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.secret_side(1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2039)
