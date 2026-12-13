extends LevelDef
## Generated (Tidal Reef 21/36, tier 2): ice_lane, gap_hop, drop_run, run, bridge_build.


func _init() -> void:
	id = &"tr_21"
	title = "Kelp Ice"
	hint = "Ice keeps your speed. Roll off the edges. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.1
	silver_time = 33.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(10, 2)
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
	t.run(10, 1)
	t.tip("A clean roll")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.secret_below(-1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3027)
