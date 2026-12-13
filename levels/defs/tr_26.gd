extends LevelDef
## Generated (Tidal Reef 26/36, tier 2): reef_cannon, bounce_up, step_climb, mud_pit, ferry_pair.


func _init() -> void:
	id = &"tr_26"
	title = "Kelp Cannon"
	hint = "Aim for the far ledge. Climb as you go. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 40.4
	silver_time = 64.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3032)
