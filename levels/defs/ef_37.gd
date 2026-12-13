extends LevelDef
## Generated (Ember Foundry 37/48, tier 2): gap_hop, bridge_race, zigzag, belt_fight, belt_crumble.


func _init() -> void:
	id = &"ef_37"
	title = "Forge Leap"
	hint = "Mind the gaps. Zigzag onward. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 36.3
	silver_time = 58.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.secret_below(-1)
	t.run(3, 1)
	t.belt(10, true, 6)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2043)
