extends LevelDef
## Generated (Glassworks 24/36, tier 1): ice_turn, step_climb, beam_narrow, zigzag.


func _init() -> void:
	id = &"gw_24"
	title = "Prism Turn"
	hint = "Brake before the corner. Stay on the beam. Shard and shimmer, mind the seams."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 21.6
	silver_time = 34.6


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
	t.secret_side(-1)
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(30)
