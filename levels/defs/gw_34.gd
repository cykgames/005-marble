extends LevelDef
## Generated (Glassworks 34/48, tier 2): step_climb, crumble_cross, ramp_climb, bounce_gap, laser_field.


func _init() -> void:
	id = &"gw_34"
	title = "Crystal Steps"
	hint = "Climb as you go. Take the slope. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 27.5
	silver_time = 44


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.tip("Take the slope")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(40)
