extends LevelDef
## Generated (Tidal Reef 11/48, tier 1): reef_cannon, ferry, turn_loop, bridge_build.


func _init() -> void:
	id = &"tr_11"
	title = "Harbor Cannon"
	hint = "Aim for the far ledge. Follow the turns. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 29.2
	silver_time = 46.7
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.finish()
	b.scenery(3017)
