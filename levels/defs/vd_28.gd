extends LevelDef
## Generated (Verdant Deep 28/48, tier 2): drop_run, gap_hop, arena, patrol_run, sentry_run.


func _init() -> void:
	id = &"vd_28"
	title = "Canopy Watch"
	hint = "Roll off the edges. Clear the ring. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 24.3
	silver_time = 38.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1034)
