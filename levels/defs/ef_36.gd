extends LevelDef
## Generated (Ember Foundry 36/36, tier 2): turn_loop, gap_hop, slalom, run, sentry_run.


func _init() -> void:
	id = &"ef_36"
	title = "Cinder Loop"
	hint = "Follow the turns. Weave between the blocks. Slag underfoot, the forge waits."
	biome = preload("res://resources/biomes/ember.tres")
	gold_time = 23.3
	silver_time = 37.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(12, 1)
	t.tip("A clean roll")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(2042)
