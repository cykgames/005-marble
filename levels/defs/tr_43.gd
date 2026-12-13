extends LevelDef
## Generated (Tidal Reef 43/48, tier 2): ice_lane, gap_hop, drop_run, ferry_pair, reef_cannon.


func _init() -> void:
	id = &"tr_43"
	title = "Tide Ice"
	hint = "Ice keeps your speed. Roll off the edges. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 38.9
	silver_time = 62.2
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(12, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3049)
