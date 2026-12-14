extends LevelDef
## Generated (Ember Foundry 35/48, tier 2): laser_field, slalom, ferry, sentry_run, gap_hop.


func _init() -> void:
	id = &"ef_35"
	title = "Iron Lasers"
	hint = "Wait for the dark. The platform will not wait. Heat and hurry, keep rolling."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 34.7
	silver_time = 55.5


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
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2041)
