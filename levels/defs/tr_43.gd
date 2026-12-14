extends LevelDef
## Generated (Tidal Reef 43/48, tier 2): ice_lane, gap_hop, jet_run, ferry_pair, drop_run.


func _init() -> void:
	id = &"tr_43"
	title = "Tide Ice"
	hint = "Ice keeps your speed. The current pushes you along. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 36.7
	silver_time = 58.7
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(12, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3049)
