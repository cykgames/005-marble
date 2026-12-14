extends LevelDef
## Generated (Glassworks 8/48, tier 0): ice_turn, ice_lane, ferry.


func _init() -> void:
	id = &"gw_08"
	title = "Mirror Turn"
	hint = "Brake before the corner. Ice keeps your speed. Every pane remembers a footprint."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 22
	silver_time = 35.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(8, 1)
	t.turn(Trail.RIGHT)
	t.ice(8, 1)
	t.ice(10, 2)
	t.run(3, 1)
	t.mover(6, 8)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.finish()
	b.scenery(14)
