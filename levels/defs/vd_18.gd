extends LevelDef
## Generated (Verdant Deep 18/48, tier 2): key_gate, arena, run, bounce_up, gap_hop.


func _init() -> void:
	id = &"vd_18"
	title = "Canopy Lock"
	hint = "The key opens the gate. A clean roll. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 23.3
	silver_time = 37.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.secret_below(-1)
	t.checkpoint()
	t.run(8, 3)
	t.tip("A clean roll")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1024)
