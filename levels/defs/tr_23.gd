extends LevelDef
## Generated (Tidal Reef 23/36, tier 2): bounce_up, bounce_gap, mud_pit, belt_ride, fan_lift.


func _init() -> void:
	id = &"tr_23"
	title = "Kelp Bounce"
	hint = "The pad throws you up. The tar slows you down. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 21.7
	silver_time = 34.7
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.secret_below(1)
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3029)
