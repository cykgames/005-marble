extends LevelDef
## Generated (Tidal Reef 48/48, tier 2): reef_cannon, step_climb, bounce_gap, turn_loop, ice_lane.


func _init() -> void:
	id = &"tr_48"
	title = "Tide Steps"
	hint = "Aim for the far ledge. Bounce up, jump the gap. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 23.3
	silver_time = 37.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.ice(12, 3)
	t.tip("Ice keeps your speed")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3054)
