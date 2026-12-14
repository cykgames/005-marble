extends LevelDef
## Generated (Glassworks 28/48, tier 2): beam_narrow, turntable, fan_bridge, zigzag, bridge_build.


func _init() -> void:
	id = &"gw_28"
	title = "Crystal Beam"
	hint = "Stay on the beam. Fan up, bridge across. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 31.7
	silver_time = 50.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.beam(12, 1)
	t.run(3, 1)
	t.run(3, 1)
	t.turntable(2.8, 1.1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.tip("Fan up, bridge across")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(34)
