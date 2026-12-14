extends LevelDef
## Generated (Tidal Reef 8/48, tier 1): step_climb, reef_cannon, bounce_up, jet_run.


func _init() -> void:
	id = &"tr_08"
	title = "Coral Steps"
	hint = "Climb as you go. The pad throws you up. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.4
	silver_time = 34.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(9, 0.0)
	t.run(16, 2)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.jet(12, 8.5)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.finish()
	b.scenery(3014)
