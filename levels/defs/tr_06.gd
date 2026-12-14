extends LevelDef
## Generated (Tidal Reef 6/48, tier 1): ferry, turn_loop, ferry_pair, bounce_up.


func _init() -> void:
	id = &"tr_06"
	title = "Pearl Ferry"
	hint = "The platform will not wait. Two ferries, no hurry. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 37.8
	silver_time = 60.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.secret_guard(3.0, 3.6)
	t.checkpoint()
	t.run(3, 1)
	t.mover(6, 7.0)
	t.run(4, 1)
	t.mover(6, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.run(3, 1)
	t.bounce(2.5)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.finish()
	b.scenery(3012)
