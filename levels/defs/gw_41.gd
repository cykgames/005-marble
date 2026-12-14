extends LevelDef
## Generated (Glassworks 41/48, tier 2): bridge_build, ice_lane, laser_field, fan_lift, turn_loop.


func _init() -> void:
	id = &"gw_41"
	title = "Prism Bridge"
	hint = "The button builds the bridge. Wait for the dark. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 25
	silver_time = 40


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
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(47)
