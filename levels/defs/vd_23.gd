extends LevelDef
## Generated (Verdant Deep 23/36, tier 2): ferry, gap_hop, turn_loop, drop_run, sentry_run.


func _init() -> void:
	id = &"vd_23"
	title = "Root Ferry"
	hint = "The platform will not wait. Follow the turns. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26.5
	silver_time = 42.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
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
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1029)
