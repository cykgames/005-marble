extends LevelDef
## Generated (Verdant Deep 21/36, tier 2): sentry_run, arena, turn_loop, drop_run, crumble_cross.


func _init() -> void:
	id = &"vd_21"
	title = "Fern Watch"
	hint = "The sentry shoots on a timer. Follow the turns. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 28
	silver_time = 44.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1027)
