extends LevelDef
## Generated (Tidal Reef 22/36, tier 2): bounce_up, ferry_pair, run, gap_hop, mud_pit.


func _init() -> void:
	id = &"tr_22"
	title = "Coral Bounce"
	hint = "The pad throws you up. A clean roll. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 35.7
	silver_time = 57.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.checkpoint()
	t.run(8, 1)
	t.tip("A clean roll")
	t.secret_below(-1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3028)
