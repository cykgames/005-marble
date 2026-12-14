extends LevelDef
## Generated (Glassworks 32/48, tier 2): ice_lane, turn_loop, bridge_build, ferry, laser_field.


func _init() -> void:
	id = &"gw_32"
	title = "Mirror Ice"
	hint = "Ice keeps your speed. The button builds the bridge. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 33.2
	silver_time = 53.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(12, 2)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.secret_side(-1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(38)
