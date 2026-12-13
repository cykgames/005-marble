extends LevelDef
## Generated (Glassworks 16/36, tier 1): ice_turn, fan_lift, slalom, crumble_cross.


func _init() -> void:
	id = &"gw_16"
	title = "Crystal Turn"
	hint = "Brake before the corner. Weave between the blocks. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 22.8
	silver_time = 36.5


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
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.finish()
	b.scenery(22)
