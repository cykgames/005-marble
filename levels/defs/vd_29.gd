extends LevelDef
## Generated (Verdant Deep 29/48, tier 2): crumble_cross, sentry_run, bounce_up, mud_pit, belt_ride.


func _init() -> void:
	id = &"vd_29"
	title = "Root Crumble"
	hint = "The tiles will not hold. The pad throws you up. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 25.6
	silver_time = 41


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.secret_side(1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1035)
