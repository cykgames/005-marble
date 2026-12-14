extends LevelDef
## Generated (Ember Foundry 6/48, tier 1): run, slalom, step_climb, bridge_race.


func _init() -> void:
	id = &"ef_06"
	title = "Coal Weave"
	hint = "A clean roll. Climb as you go. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 26.2
	silver_time = 41.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(10, 3)
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.bridge(10, 5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.finish()
	b.scenery(2012)
