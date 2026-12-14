extends LevelDef
## Generated (Tidal Reef 16/48, tier 2): bounce_up, mud_pit, turn_loop, ferry_pair, fan_lift.


func _init() -> void:
	id = &"tr_16"
	title = "Harbor Bounce"
	hint = "The pad throws you up. Follow the turns. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 35.8
	silver_time = 57.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3022)
