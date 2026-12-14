extends LevelDef
## Generated (Verdant Deep 2/48, tier 1): belt_ride, drop_run, sentry_run, step_climb.


func _init() -> void:
	id = &"vd_02"
	title = "Thorn Belt"
	hint = "The belt carries you. The sentry shoots on a timer. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 18.2
	silver_time = 29.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(12, false, 5)
	t.run(4, 1)
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.secret_side(1)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.finish()
	b.scenery(1008)
