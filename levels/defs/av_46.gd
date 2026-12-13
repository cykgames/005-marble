extends LevelDef
## Generated (Aurora Veil 46/48, tier 2): bridge_race, ferry, laser_mover, sentry_run, bounce_up.


func _init() -> void:
	id = &"av_46"
	title = "Nimbus Bridge"
	hint = "Beat the bridge timer. The lasers wait for no platform. Dark, bright, and slightly sideways."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 42.7
	silver_time = 68.3
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7.0)
	t.lasers(2, 4.5)
	t.run(4, 1)
	t.tip("The lasers wait for no platform")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.FLARE)
	t.finish()
	b.scenery(4052)
