extends LevelDef
## Generated (Ember Foundry 20/48, tier 2): gap_hop, zigzag, laser_field, slalom, run.


func _init() -> void:
	id = &"ef_20"
	title = "Slag Leap"
	hint = "Mind the gaps. Wait for the dark. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 30.1
	silver_time = 48.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.secret_side(-1)
	t.checkpoint()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(12, 1)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2026)
