extends LevelDef
## Generated (Tidal Reef 34/48, tier 2): bounce_gap, ice_lane, zigzag, bridge_build, belt_ride.


func _init() -> void:
	id = &"tr_34"
	title = "Spray Ice"
	hint = "Bounce up, jump the gap. Zigzag onward. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 24.3
	silver_time = 38.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.ice(14, 2)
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
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3040)
