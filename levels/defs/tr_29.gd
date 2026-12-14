extends LevelDef
## Generated (Tidal Reef 29/48, tier 2): fan_lift, belt_ride, bounce_gap, fan_bridge, zigzag.


func _init() -> void:
	id = &"tr_29"
	title = "Harbor Fan"
	hint = "Ride the updraft. Bounce up, jump the gap. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 27.9
	silver_time = 44.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.secret_side(1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3035)
