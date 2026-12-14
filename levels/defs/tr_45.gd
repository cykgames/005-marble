extends LevelDef
## Generated (Tidal Reef 45/48, tier 2): reef_cannon, bounce_gap, jet_run, step_climb, mud_pit.


func _init() -> void:
	id = &"tr_45"
	title = "Spray Current"
	hint = "Aim for the far ledge. The current pushes you along. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 27.7
	silver_time = 44.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3051)
