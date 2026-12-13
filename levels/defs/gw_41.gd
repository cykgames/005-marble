extends LevelDef
## Generated (Glassworks 41/48, tier 2): bridge_build, ice_lane, laser_field, slalom, crumble_cross.


func _init() -> void:
	id = &"gw_41"
	title = "Prism Bridge"
	hint = "The button builds the bridge. Wait for the dark. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 33
	silver_time = 52.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.ice(14, 2)
	t.checkpoint()
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.secret_side(-1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(47)
