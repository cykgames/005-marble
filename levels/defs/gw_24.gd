extends LevelDef
## Generated (Glassworks 24/48, tier 1): ice_turn, step_climb, beam_narrow, ferry.


func _init() -> void:
	id = &"gw_24"
	title = "Prism Turn"
	hint = "Brake before the corner. Stay on the beam. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 26.8
	silver_time = 42.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.ice(8, 1)
	t.turn(Trail.RIGHT)
	t.ice(8, 1)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.beam(14, 2)
	t.run(3, 1)
	t.tip("Stay on the beam")
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.finish()
	b.scenery(30)
