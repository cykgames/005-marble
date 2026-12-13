extends LevelDef
## Generated (Aurora Veil 36/36, tier 2): crumble_cross, beam_narrow, sentry_run, ferry, patrol_run.


func _init() -> void:
	id = &"av_36"
	title = "Veil Beam"
	hint = "The tiles will not hold. The sentry shoots on a timer. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 30.2
	silver_time = 48.3
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(14, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4042)
