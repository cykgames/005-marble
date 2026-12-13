extends LevelDef
## Generated (Glassworks 13/36, tier 1): gap_hop, ferry, crumble_cross, ice_turn.


func _init() -> void:
	id = &"gw_13"
	title = "Frost Leap"
	hint = "Mind the gaps. The tiles will not hold. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 27.6
	silver_time = 44.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.secret_below(-1)
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.ice(8, 1)
	t.turn(Trail.RIGHT)
	t.ice(8, 1)
	t.tip("Brake before the corner")
	t.finish()
	b.scenery(19)
