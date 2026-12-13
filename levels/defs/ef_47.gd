extends LevelDef
## Generated (Ember Foundry 47/48, tier 2): bridge_race, belt_crumble, run, laser_field, beam_narrow.


func _init() -> void:
	id = &"ef_47"
	title = "Coal Bridge"
	hint = "Beat the bridge timer. A clean roll. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 34.6
	silver_time = 55.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(8, 2)
	t.tip("A clean roll")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2053)
