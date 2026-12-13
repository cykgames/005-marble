extends LevelDef
## Generated (Ember Foundry 15/36, tier 2): bridge_race, slalom, ferry, run, bumper_alley.


func _init() -> void:
	id = &"ef_15"
	title = "Forge Bridge"
	hint = "Beat the bridge timer. The platform will not wait. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 39.8
	silver_time = 63.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(8, 3)
	t.tip("A clean roll")
	t.run(3, 1)
	t.bumpers(5)
	t.run(4, 1)
	t.tip("The bumpers scatter you")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(2021)
