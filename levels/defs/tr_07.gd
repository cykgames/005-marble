extends LevelDef
## Generated (Tidal Reef 7/36, tier 1): reef_cannon, ice_lane, bridge_build, belt_ride.


func _init() -> void:
	id = &"tr_07"
	title = "Tide Cannon"
	hint = "Aim for the far ledge. The button builds the bridge. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 24.2
	silver_time = 38.7
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.ice(14, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.belt(10, false, 5)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.finish()
	b.scenery(3013)
