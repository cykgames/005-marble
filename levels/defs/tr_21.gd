extends LevelDef
## Generated (Tidal Reef 21/48, tier 2): ice_lane, gap_hop, jet_run, run, bridge_build.


func _init() -> void:
	id = &"tr_21"
	title = "Kelp Ice"
	hint = "Ice keeps your speed. The current pushes you along. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.3
	silver_time = 34.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(10, 2)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(8, 3)
	t.tip("A clean roll")
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3027)
