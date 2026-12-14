extends LevelDef
## Generated (Verdant Deep 8/48, tier 1): sentry_run, bounce_gap, ferry, drop_run.


func _init() -> void:
	id = &"vd_08"
	title = "Thorn Watch"
	hint = "The sentry shoots on a timer. The platform will not wait. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 23.2
	silver_time = 37.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.finish()
	b.scenery(1014)
