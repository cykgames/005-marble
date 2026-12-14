extends LevelDef
## Generated (Tidal Reef 46/48, tier 2): ice_lane, run, belt_ride, bridge_build, ferry.


func _init() -> void:
	id = &"tr_46"
	title = "Harbor Ice"
	hint = "Ice keeps your speed. The belt carries you. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 30
	silver_time = 48


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(14, 2)
	t.run(10, 3)
	t.checkpoint()
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.secret_below(-1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3052)
