extends LevelDef
## Generated (Ember Foundry 19/36, tier 2): crumble_cross, laser_field, belt_crumble, slalom, bridge_race.


func _init() -> void:
	id = &"ef_19"
	title = "Cinder Crumble"
	hint = "The tiles will not hold. The belt feeds the crumble. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 41.6
	silver_time = 66.6
	gravity_scale = 1.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2025)
