extends LevelDef
## Generated (Tidal Reef 48/48, tier 2): reef_cannon, step_climb, jet_run, bridge_build, fan_lift.


func _init() -> void:
	id = &"tr_48"
	title = "Tide Steps"
	hint = "Aim for the far ledge. The current pushes you along. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 26.2
	silver_time = 41.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.tip("The cannon throws you far")
	t.cannon(10, 0.0)
	t.run(16, 2)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(14, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(3054)
