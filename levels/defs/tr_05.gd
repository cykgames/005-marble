extends LevelDef
## Generated (Tidal Reef 5/48, tier 1): turn_loop, zigzag, ferry, jet_run.


func _init() -> void:
	id = &"tr_05"
	title = "Harbor Loop"
	hint = "Follow the turns. The platform will not wait. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 27.8
	silver_time = 44.5


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.jet(14, 8.5)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.finish()
	b.scenery(3011)
