extends LevelDef
## Generated (Tidal Reef 15/48, tier 2): belt_ride, drop_run, mud_pit, fan_lift, bridge_build.


func _init() -> void:
	id = &"tr_15"
	title = "Kelp Belt"
	hint = "The belt carries you. The tar slows you down. The reef wakes with the tide."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 24
	silver_time = 38.4
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(3021)
