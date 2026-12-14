extends LevelDef
## Generated (Tidal Reef 26/48, tier 2): reef_cannon, bounce_up, drop_run, ice_lane, mud_pit.


func _init() -> void:
	id = &"tr_26"
	title = "Kelp Cannon"
	hint = "Aim for the far ledge. Roll off the edges. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 24.8
	silver_time = 39.7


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
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.ice(12, 1)
	t.tip("Ice keeps your speed")
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3032)
