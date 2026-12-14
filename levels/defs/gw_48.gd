extends LevelDef
## Generated (Glassworks 48/48, tier 2): fan_bridge, beam_narrow, fan_lift, bridge_build, crumble_cross.


func _init() -> void:
	id = &"gw_48"
	title = "Prism Beam"
	hint = "Fan up, bridge across. Ride the updraft. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 30.6
	silver_time = 49


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(12, 4.5, 2)
	t.run(4, 1)
	t.run(3, 1)
	t.beam(10, 1)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(54)
