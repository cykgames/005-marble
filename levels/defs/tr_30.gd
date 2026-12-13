extends LevelDef
## Generated (Tidal Reef 30/36, tier 2): reef_cannon, bridge_build, ferry_pair, drop_run, turn_loop.


func _init() -> void:
	id = &"tr_30"
	title = "Spray Cannon"
	hint = "Aim for the far ledge. Two ferries, no hurry. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 40.6
	silver_time = 65


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.checkpoint()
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
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3036)
