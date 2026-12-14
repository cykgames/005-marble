extends LevelDef
## Generated (Ember Foundry 12/48, tier 1): turn_loop, bridge_race, belt_crumble, ferry.


func _init() -> void:
	id = &"ef_12"
	title = "Coal Loop"
	hint = "Follow the turns. The belt feeds the crumble. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 34.4
	silver_time = 55


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(8, false, 5)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.finish()
	b.scenery(2018)
