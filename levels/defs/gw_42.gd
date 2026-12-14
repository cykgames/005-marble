extends LevelDef
## Generated (Glassworks 42/48, tier 2): ice_turn, beam_narrow, fan_lift, slalom, fan_bridge.


func _init() -> void:
	id = &"gw_42"
	title = "Prism Fan"
	hint = "Brake before the corner. Ride the updraft. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 30.6
	silver_time = 49


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(8, 1)
	t.turn(Trail.LEFT)
	t.ice(8, 1)
	t.secret_side(-1)
	t.run(3, 1)
	t.beam(10, 2)
	t.run(3, 1)
	t.checkpoint()
	t.run(3, 1)
	t.fan(4)
	t.run(4, 1)
	t.tip("Ride the updraft")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.fan(3.5)
	t.bridge(10, 4.5, 2)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(48)
