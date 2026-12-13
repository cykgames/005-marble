extends LevelDef
## Generated (Tidal Reef 32/36, tier 2): ferry, zigzag, run, step_climb, mud_pit.


func _init() -> void:
	id = &"tr_32"
	title = "Coral Ferry"
	hint = "The platform will not wait. A clean roll. Salt spray and slick stone."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 30.8
	silver_time = 49.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(10, 1)
	t.tip("A clean roll")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.secret_below(1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3038)
