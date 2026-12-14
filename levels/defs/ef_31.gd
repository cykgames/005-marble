extends LevelDef
## Generated (Ember Foundry 31/48, tier 2): gap_hop, belt_crumble, crumble_cross, bridge_race, run.


func _init() -> void:
	id = &"ef_31"
	title = "Cinder Leap"
	hint = "Mind the gaps. The tiles will not hold. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 32.3
	silver_time = 51.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.secret_below(-1)
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(8, 2)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(2037)
