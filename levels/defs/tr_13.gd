extends LevelDef
## Generated (Tidal Reef 13/48, tier 2): bounce_gap, bounce_up, zigzag, belt_ride, step_climb.


func _init() -> void:
	id = &"tr_13"
	title = "Tide Bounce"
	hint = "Bounce up, jump the gap. Zigzag onward. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.5
	silver_time = 34.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3019)
