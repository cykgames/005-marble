extends LevelDef
## Generated (Tidal Reef 17/48, tier 2): reef_cannon, belt_ride, turn_loop, ferry_pair, drop_run.


func _init() -> void:
	id = &"tr_17"
	title = "Pearl Cannon"
	hint = "Aim for the far ledge. Follow the turns. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 40.2
	silver_time = 64.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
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
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3023)
