extends LevelDef
## Generated (Verdant Deep 48/48, tier 2): bounce_up, mud_pit, bounce_gap, key_gate, sentry_run.


func _init() -> void:
	id = &"vd_48"
	title = "Canopy Tar"
	hint = "The pad throws you up. Bounce up, jump the gap. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 20.1
	silver_time = 32.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.run(4, 1)
	t.sentry(0.0, 3.0, 12)
	t.run(4, 1)
	t.tip("The sentry shoots on a timer")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1054)
