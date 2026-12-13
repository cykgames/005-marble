extends LevelDef
## Generated (Ember Foundry 2/36, tier 1): zigzag, laser_field, bridge_race, belt_fight.


func _init() -> void:
	id = &"ef_02"
	title = "Slag Zigzag"
	hint = "Zigzag onward. Beat the bridge timer. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 34.2
	silver_time = 54.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.run(3, 1)
	t.lasers(3, 4.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(3, 1)
	t.belt(12, true, 5)
	t.run(4, 1)
	t.tip("Roll back against the belt")
	t.finish()
	b.scenery(2008)
