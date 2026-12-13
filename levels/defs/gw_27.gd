extends LevelDef
## Generated (Glassworks 27/36, tier 2): bounce_gap, ice_lane, ramp_climb, bridge_build, turn_loop.


func _init() -> void:
	id = &"gw_27"
	title = "Shard Bounce"
	hint = "Bounce up, jump the gap. Take the slope. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 22.5
	silver_time = 36


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.ice(14, 2)
	t.checkpoint()
	t.run(3, 1)
	t.ramp(8, 3)
	t.run(4, 1)
	t.tip("Take the slope")
	t.run(3, 1)
	t.bridge(14, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.secret_side(1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(33)
