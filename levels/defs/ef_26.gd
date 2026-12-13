extends LevelDef
## Generated (Ember Foundry 26/36, tier 2): crumble_cross, belt_crumble, beam_narrow, belt_fight, run.


func _init() -> void:
	id = &"ef_26"
	title = "Forge Belt"
	hint = "The tiles will not hold. Stay on the beam. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 32.2
	silver_time = 51.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.run(12, 1)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2032)
