extends LevelDef
## Generated (Tidal Reef 38/48, tier 2): bounce_up, run, jet_run, gap_hop, ferry_pair.


func _init() -> void:
	id = &"tr_38"
	title = "Coral Current"
	hint = "The pad throws you up. The current pushes you along. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 35.3
	silver_time = 56.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(10, 3)
	t.checkpoint()
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3044)
