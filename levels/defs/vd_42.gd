extends LevelDef
## Generated (Verdant Deep 42/48, tier 2): arena, zigzag, mud_pit, run, bounce_gap.


func _init() -> void:
	id = &"vd_42"
	title = "Canopy Ring"
	hint = "Clear the ring. The tar slows you down. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 28.7
	silver_time = 45.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(8, 3)
	t.tip("A clean roll")
	t.secret_below(-1)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1048)
