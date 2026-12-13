extends LevelDef
## Generated (Verdant Deep 33/36, tier 2): drop_run, crumble_cross, step_climb, sentry_run, bounce_gap.


func _init() -> void:
	id = &"vd_33"
	title = "Vine Descent"
	hint = "Roll off the edges. Climb as you go. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 21.9
	silver_time = 35


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1039)
