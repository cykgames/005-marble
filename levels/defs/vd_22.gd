extends LevelDef
## Generated (Verdant Deep 22/48, tier 2): sentry_run, step_climb, zigzag, belt_ride, turn_loop.


func _init() -> void:
	id = &"vd_22"
	title = "Root Watch"
	hint = "The sentry shoots on a timer. Zigzag onward. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 22.4
	silver_time = 35.8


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
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.secret_below(-1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1028)
