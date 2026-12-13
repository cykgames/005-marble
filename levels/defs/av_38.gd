extends LevelDef
## Generated (Aurora Veil 38/48, tier 2): run, sentry_run, dark_crumbles, fan_lift, ferry.


func _init() -> void:
	id = &"av_38"
	title = "Comet Fan"
	hint = "A clean roll. The dark hides the tiles. The veil hides the way down."
	biome = preload("res://resources/biomes/aurora.tres")
	gold_time = 28.6
	silver_time = 45.8
	dark = true
	wind = Vector3(2, 0.0, 0.0)


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(10, 3)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.tip("Tiles you can only see in the dark")
	t.crumbles(6, false)
	t.run(4, 1)
	t.secret_below(-1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(4044)
