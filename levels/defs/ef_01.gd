extends LevelDef
## Generated (Ember Foundry 1/36, tier 1): laser_field, bridge_race, ferry, run.


func _init() -> void:
	id = &"ef_01"
	title = "Cinder Lasers"
	hint = "Wait for the dark. The platform will not wait. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 34.6
	silver_time = 55.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.lasers(3, 4.5)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 5, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.secret_below(1)
	t.run(8, 2)
	t.tip("A clean roll")
	t.finish()
	b.scenery(2007)
