extends LevelDef
## Generated (Tidal Reef 16/36, tier 2): bounce_up, mud_pit, zigzag, fan_lift, ferry_pair.


func _init() -> void:
	id = &"tr_16"
	title = "Harbor Bounce"
	hint = "The pad throws you up. Zigzag onward. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 37.6
	silver_time = 60.2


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
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.mover(8, 7.0)
	t.run(4, 1)
	t.mover(8, 7.0)
	t.run(5, 1)
	t.tip("Two ferries, no hurry")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3022)
