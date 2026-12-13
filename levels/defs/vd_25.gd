extends LevelDef
## Generated (Verdant Deep 25/36, tier 2): sentry_run, crumble_cross, bounce_up, belt_ride, slalom.


func _init() -> void:
	id = &"vd_25"
	title = "Mossy Watch"
	hint = "The sentry shoots on a timer. The pad throws you up. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26.2
	silver_time = 41.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1031)
