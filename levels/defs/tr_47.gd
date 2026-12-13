extends LevelDef
## Generated (Tidal Reef 47/48, tier 2): fan_bridge, step_climb, bounce_up, bounce_gap, fan_lift.


func _init() -> void:
	id = &"tr_47"
	title = "Tide Fan"
	hint = "Fan up, bridge across. The pad throws you up. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 23.7
	silver_time = 37.9
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.secret_side(-1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3053)
