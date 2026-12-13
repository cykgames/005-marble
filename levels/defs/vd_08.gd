extends LevelDef
## Generated (Verdant Deep 8/36, tier 1): sentry_run, ferry, drop_run, zigzag.


func _init() -> void:
	id = &"vd_08"
	title = "Thorn Watch"
	hint = "The sentry shoots on a timer. Roll off the edges. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 25.2
	silver_time = 40.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(1014)
