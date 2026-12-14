extends LevelDef
## Generated (Tidal Reef 41/48, tier 2): mud_pit, fan_lift, belt_ride, bounce_up, turn_loop.


func _init() -> void:
	id = &"tr_41"
	title = "Harbor Tar"
	hint = "The tar slows you down. The belt carries you. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.6
	silver_time = 34.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.secret_side(1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3047)
