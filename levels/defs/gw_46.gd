extends LevelDef
## Generated (Glassworks 46/48, tier 2): fan_bridge, beam_narrow, bridge_build, turn_loop, crumble_cross.


func _init() -> void:
	id = &"gw_46"
	title = "Crystal Fan"
	hint = "Fan up, bridge across. The button builds the bridge. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 32
	silver_time = 51.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(12, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(52)
