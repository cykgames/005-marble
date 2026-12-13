extends LevelDef
## Generated (Glassworks 32/36, tier 2): ice_lane, turn_loop, bridge_build, ramp_climb, slalom.


func _init() -> void:
	id = &"gw_32"
	title = "Mirror Ice"
	hint = "Ice keeps your speed. The button builds the bridge. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 26.4
	silver_time = 42.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(14, 1)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.tip("Take the slope")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(38)
