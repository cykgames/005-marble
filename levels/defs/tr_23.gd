extends LevelDef
## Generated (Tidal Reef 23/48, tier 2): bounce_up, bounce_gap, mud_pit, fan_lift, step_climb.


func _init() -> void:
	id = &"tr_23"
	title = "Coral Bounce"
	hint = "The pad throws you up. The tar slows you down. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 19.9
	silver_time = 31.8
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
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.secret_below(1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3029)
