extends LevelDef
## Generated (Ember Foundry 46/48, tier 2): laser_field, slalom, belt_crumble, zigzag, bridge_race.


func _init() -> void:
	id = &"ef_46"
	title = "Bellows Lasers"
	hint = "Wait for the dark. The belt feeds the crumble. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 40
	silver_time = 64


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2052)
