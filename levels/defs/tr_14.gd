extends LevelDef
## Generated (Tidal Reef 14/48, tier 2): turn_loop, gap_hop, belt_ride, bounce_up, drop_run.


func _init() -> void:
	id = &"tr_14"
	title = "Kelp Loop"
	hint = "Follow the turns. The belt carries you. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 20.5
	silver_time = 32.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3020)
