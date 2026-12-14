extends LevelDef
## Generated (Tidal Reef 22/48, tier 2): bounce_up, ferry_pair, jet_run, gap_hop, ferry.


func _init() -> void:
	id = &"tr_22"
	title = "Pearl Bounce"
	hint = "The pad throws you up. The current pushes you along. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 42.5
	silver_time = 68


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
	t.secret_side(-1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(10, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3028)
