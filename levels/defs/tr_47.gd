extends LevelDef
## Generated (Tidal Reef 47/48, tier 2): fan_bridge, step_climb, run, jet_run, fan_lift.


func _init() -> void:
	id = &"tr_47"
	title = "Pearl Fan"
	hint = "Fan up, bridge across. A clean roll. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 26
	silver_time = 41.6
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
	t.checkpoint()
	t.run(10, 3)
	t.tip("A clean roll")
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3053)
