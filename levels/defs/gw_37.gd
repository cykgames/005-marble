extends LevelDef
## Generated (Glassworks 37/48, tier 2): fan_lift, zigzag, bridge_build, laser_field, fan_bridge.


func _init() -> void:
	id = &"gw_37"
	title = "Mirror Fan"
	hint = "Ride the updraft. The button builds the bridge. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 32.8
	silver_time = 52.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(43)
