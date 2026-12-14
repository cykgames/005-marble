extends LevelDef
## Generated (Verdant Deep 48/48, tier 2): bounce_up, mud_pit, belt_crumble, jet_run, key_gate.


func _init() -> void:
	id = &"vd_48"
	title = "Mossy Bounce"
	hint = "The pad throws you up. The belt feeds the crumble. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26.2
	silver_time = 41.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(3, 1)
	t.jet(10, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1054)
