extends LevelDef
## Generated (Tidal Reef 11/36, tier 1): reef_cannon, ferry, fan_lift, bridge_build.


func _init() -> void:
	id = &"tr_11"
	title = "Harbor Cannon"
	hint = "Aim for the far ledge. Ride the updraft. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 28.2
	silver_time = 45.1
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
	t.run(3, 1)
	t.fan(3)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.secret_side(1)
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.finish()
	b.scenery(3017)
