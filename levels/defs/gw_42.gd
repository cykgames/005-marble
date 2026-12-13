extends LevelDef
## Generated (Glassworks 42/48, tier 2): ice_turn, beam_narrow, fan_lift, ramp_climb, laser_field.


func _init() -> void:
	id = &"gw_42"
	title = "Frost Turn"
	hint = "Brake before the corner. Ride the updraft. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 25.4
	silver_time = 40.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(8, 1)
	t.turn(Trail.RIGHT)
	t.ice(8, 1)
	t.run(3, 1)
	t.beam(10, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.tip("Take the slope")
	t.run(3, 1)
	t.lasers(3, 4)
	t.run(4, 1)
	t.tip("Wait for the dark")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(48)
