extends LevelDef
## Generated (Tidal Reef 46/48, tier 2): ice_lane, run, drop_run, bridge_build, ferry.


func _init() -> void:
	id = &"tr_46"
	title = "Harbor Ice"
	hint = "Ice keeps your speed. Roll off the edges. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 29
	silver_time = 46.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(14, 2)
	t.run(10, 3)
	t.checkpoint()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3052)
