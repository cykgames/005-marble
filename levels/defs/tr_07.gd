extends LevelDef
## Generated (Tidal Reef 7/48, tier 1): reef_cannon, ice_lane, bridge_build, zigzag.


func _init() -> void:
	id = &"tr_07"
	title = "Tide Cannon"
	hint = "Aim for the far ledge. The button builds the bridge. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 23.2
	silver_time = 37.1
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.ice(10, 3)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(10, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.secret_below(1)
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(3013)
