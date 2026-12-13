extends LevelDef
## Generated (Glassworks 46/48, tier 2): fan_bridge, beam_narrow, bridge_build, laser_field, turn_loop.


func _init() -> void:
	id = &"gw_46"
	title = "Prism Fan"
	hint = "Fan up, bridge across. The button builds the bridge. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 32.8
	silver_time = 52.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(10, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(52)
