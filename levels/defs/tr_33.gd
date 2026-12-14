extends LevelDef
## Generated (Tidal Reef 33/48, tier 2): run, bounce_up, jet_run, gap_hop, turn_loop.


func _init() -> void:
	id = &"tr_33"
	title = "Kelp Current"
	hint = "A clean roll. The current pushes you along. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 20.9
	silver_time = 33.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(12, 3)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(14, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.secret_guard(3.0, 3.6)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3039)
