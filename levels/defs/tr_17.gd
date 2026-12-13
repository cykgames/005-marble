extends LevelDef
## Generated (Tidal Reef 17/36, tier 2): reef_cannon, belt_ride, zigzag, fan_lift, ferry_pair.


func _init() -> void:
	id = &"tr_17"
	title = "Pearl Cannon"
	hint = "Aim for the far ledge. Zigzag onward. Salt spray and slick stone."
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
	t.belt(10, false, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3023)
