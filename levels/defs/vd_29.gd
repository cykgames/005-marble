extends LevelDef
## Generated (Verdant Deep 29/36, tier 2): crumble_cross, sentry_run, bounce_up, step_climb, turn_loop.


func _init() -> void:
	id = &"vd_29"
	title = "Root Crumble"
	hint = "The tiles will not hold. The pad throws you up. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 21.2
	silver_time = 33.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1035)
