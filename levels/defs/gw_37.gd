extends LevelDef
## Generated (Glassworks 37/48, tier 2): fan_lift, zigzag, bridge_build, slalom, crumble_cross.


func _init() -> void:
	id = &"gw_37"
	title = "Shard Fan"
	hint = "Ride the updraft. The button builds the bridge. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 29.2
	silver_time = 46.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(43)
