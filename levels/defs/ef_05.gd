extends LevelDef
## Generated (Ember Foundry 5/48, tier 1): belt_fight, bridge_race, bumper_alley, gap_hop.


func _init() -> void:
	id = &"ef_05"
	title = "Iron Belt"
	hint = "Roll back against the belt. The bumpers scatter you. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 30.2
	silver_time = 48.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(10, true, 5)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bumpers(4)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.secret_below(-1)
	t.finish()
	b.scenery(2011)
