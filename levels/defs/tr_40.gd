extends LevelDef
## Generated (Tidal Reef 40/48, tier 2): run, bounce_up, belt_ride, ferry_pair, turn_loop.


func _init() -> void:
	id = &"tr_40"
	title = "Spray Belt"
	hint = "A clean roll. The belt carries you. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 35.2
	silver_time = 56.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(10, 3)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.secret_below(1)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3046)
