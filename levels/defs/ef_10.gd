extends LevelDef
## Generated (Ember Foundry 10/48, tier 1): sentry_run, gap_hop, slalom, turn_loop.


func _init() -> void:
	id = &"ef_10"
	title = "Bellows Watch"
	hint = "The sentry shoots on a timer. Weave between the blocks. The line never stops. Neither do you."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 19.8
	silver_time = 31.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.finish()
	b.scenery(2016)
