extends LevelDef
## Generated (Verdant Deep 22/36, tier 2): sentry_run, step_climb, zigzag, drop_run, mud_pit.


func _init() -> void:
	id = &"vd_22"
	title = "Root Watch"
	hint = "The sentry shoots on a timer. Zigzag onward. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 24
	silver_time = 38.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1028)
