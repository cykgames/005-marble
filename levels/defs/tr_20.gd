extends LevelDef
## Generated (Tidal Reef 20/36, tier 2): reef_cannon, ferry_pair, bounce_up, fan_lift, mud_pit.


func _init() -> void:
	id = &"tr_20"
	title = "Coral Cannon"
	hint = "Aim for the far ledge. The pad throws you up. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 39.8
	silver_time = 63.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3026)
