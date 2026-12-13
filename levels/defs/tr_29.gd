extends LevelDef
## Generated (Tidal Reef 29/36, tier 2): fan_lift, belt_ride, zigzag, ice_lane, bounce_gap.


func _init() -> void:
	id = &"tr_29"
	title = "Harbor Fan"
	hint = "Ride the updraft. Zigzag onward. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.5
	silver_time = 34.4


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
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.ice(10, 1)
	t.tip("Ice keeps your speed")
	t.secret_side(-1)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3035)
