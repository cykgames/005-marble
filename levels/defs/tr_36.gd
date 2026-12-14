extends LevelDef
## Generated (Tidal Reef 36/48, tier 2): bounce_up, step_climb, ice_lane, zigzag, ferry.


func _init() -> void:
	id = &"tr_36"
	title = "Pearl Steps"
	hint = "The pad throws you up. Ice keeps your speed. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 27.6
	silver_time = 44.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.ice(10, 3)
	t.tip("Ice keeps your speed")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3042)
