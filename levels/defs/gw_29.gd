extends LevelDef
## Generated (Glassworks 29/36, tier 2): fan_bridge, gap_hop, turn_loop, ice_turn, laser_field.


func _init() -> void:
	id = &"gw_29"
	title = "Vapor Fan"
	hint = "Fan up, bridge across. Follow the turns. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 31.1
	silver_time = 49.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.ice(8, 1)
	t.turn(Trail.LEFT)
	t.ice(8, 1)
	t.tip("Brake before the corner")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(35)
