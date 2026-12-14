extends LevelDef
## Generated (Aurora Veil 4/48, tier 2): sentry_run, beam_narrow, turntable, bridge_race, turn_loop.


func _init() -> void:
	id = &"av_04"
	title = "Nimbus Watch"
	hint = "The sentry shoots on a timer. The floor turns under you. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 26.9
	silver_time = 43
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.tip("The floor turns under you")
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4010)
