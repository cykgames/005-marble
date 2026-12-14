extends LevelDef
## Generated (Verdant Deep 26/48, tier 2): mud_pit, sentry_run, turn_loop, drop_run, key_gate.


func _init() -> void:
	id = &"vd_26"
	title = "Thorn Tar"
	hint = "The tar slows you down. Follow the turns. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 20.6
	silver_time = 33


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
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
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.secret_below(-1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1032)
