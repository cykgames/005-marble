extends LevelDef
## Generated (Verdant Deep 5/36, tier 1): run, step_climb, arena, sentry_run.


func _init() -> void:
	id = &"vd_05"
	title = "Root Steps"
	hint = "A clean roll. Clear the ring. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 21.8
	silver_time = 34.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(8, 3)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.arena(14.0, 6, 1)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1011)
