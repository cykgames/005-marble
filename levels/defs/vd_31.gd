extends LevelDef
## Generated (Verdant Deep 31/36, tier 2): arena, zigzag, sentry_run, belt_ride, crumble_cross.


func _init() -> void:
	id = &"vd_31"
	title = "Mossy Ring"
	hint = "Clear the ring. The sentry shoots on a timer. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 31.2
	silver_time = 49.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.secret_guard(3.0, 3.6)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1037)
