extends LevelDef
## Generated (Verdant Deep 21/48, tier 2): sentry_run, arena, turn_loop, belt_crumble, slalom.


func _init() -> void:
	id = &"vd_21"
	title = "Fern Watch"
	hint = "The sentry shoots on a timer. Follow the turns. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 33
	silver_time = 52.8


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
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1027)
