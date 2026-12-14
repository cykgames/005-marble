extends LevelDef
## Generated (Glassworks 16/48, tier 1): ice_turn, fan_lift, slalom, bridge_build.


func _init() -> void:
	id = &"gw_16"
	title = "Crystal Turn"
	hint = "Brake before the corner. Weave between the blocks. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 21.8
	silver_time = 34.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(8, 1)
	t.turn(Trail.RIGHT)
	t.ice(8, 1)
	t.run(3, 1)
	t.fan(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.bridge(12, 0.0, 2)
	t.run(4, 1)
	t.tip("The button builds the bridge")
	t.finish()
	b.scenery(22)
