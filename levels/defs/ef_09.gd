extends LevelDef
## Generated (Ember Foundry 9/48, tier 1): run, beam_narrow, bridge_race, slalom.


func _init() -> void:
	id = &"ef_09"
	title = "Forge Beam"
	hint = "A clean roll. Beat the bridge timer. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 27
	silver_time = 43.2
	gravity_scale = 1.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(10, 3)
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.finish()
	b.scenery(2015)
