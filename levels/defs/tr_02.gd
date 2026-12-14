extends LevelDef
## Generated (Tidal Reef 2/48, tier 1): turn_loop, jet_run, step_climb, bounce_gap.


func _init() -> void:
	id = &"tr_02"
	title = "Coral Loop"
	hint = "Follow the turns. Climb as you go. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 18.2
	silver_time = 29.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(3, 1)
	t.jet(10, 8.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.finish()
	b.scenery(3008)
