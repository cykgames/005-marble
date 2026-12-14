extends LevelDef
## Generated (Verdant Deep 20/48, tier 2): bounce_up, arena, jet_run, sentry_run, turn_loop.


func _init() -> void:
	id = &"vd_20"
	title = "Thorn Bounce"
	hint = "The pad throws you up. The current pushes you along. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 25
	silver_time = 40


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(10, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.secret_guard(3.0, 3.6)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1026)
