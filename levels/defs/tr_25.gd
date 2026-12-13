extends LevelDef
## Generated (Tidal Reef 25/36, tier 2): mud_pit, belt_ride, turn_loop, reef_cannon, ferry_pair.


func _init() -> void:
	id = &"tr_25"
	title = "Tide Tar"
	hint = "The tar slows you down. Follow the turns. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 42.4
	silver_time = 67.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3031)
