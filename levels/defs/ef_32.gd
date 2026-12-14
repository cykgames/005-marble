extends LevelDef
## Generated (Ember Foundry 32/48, tier 2): run, crumble_cross, laser_field, slalom, bridge_race.


func _init() -> void:
	id = &"ef_32"
	title = "Slag Crumble"
	hint = "A clean roll. Wait for the dark. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 37.6
	silver_time = 60.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(12, 3)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2038)
