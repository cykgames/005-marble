extends LevelDef
## Generated (Aurora Veil 42/48, tier 2): veil_glide, dark_crumbles, sentry_run, patrol_run, bridge_race.


func _init() -> void:
	id = &"av_42"
	title = "Veil Glide"
	hint = "Glide the long way down. The sentry shoots on a timer. Northern lights, unreliable footing."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 29.2
	silver_time = 46.7
	dark = true


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Beat the bridge timer")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(4048)
