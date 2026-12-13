extends LevelDef
## Generated (Aurora Veil 35/36, tier 2): turn_loop, beam_narrow, bridge_race, sentry_run, run.


func _init() -> void:
	id = &"av_35"
	title = "Star Loop"
	hint = "Follow the turns. Beat the bridge timer. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26
	silver_time = 41.6
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(10, 2)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4041)
