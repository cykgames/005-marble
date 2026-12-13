extends LevelDef
## Generated (Glassworks 34/36, tier 2): step_climb, crumble_cross, ramp_climb, fan_bridge, ferry.


func _init() -> void:
	id = &"gw_34"
	title = "Crystal Steps"
	hint = "Climb as you go. Take the slope. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 36.8
	silver_time = 58.9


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
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(40)
