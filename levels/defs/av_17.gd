extends LevelDef
## Generated (Aurora Veil 17/48, tier 2): patrol_run, crumble_cross, sentry_run, veil_glide, beam_narrow.


func _init() -> void:
	id = &"av_17"
	title = "Star Watch"
	hint = "Dodge the patrol. The sentry shoots on a timer. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 23.4
	silver_time = 37.4
	dark = true
	wind = Vector3(-2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The veil carries gliders")
	t.glide(6.0, 2.5)
	t.run(8, 2)
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(4023)
