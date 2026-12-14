extends LevelDef
## Generated (Verdant Deep 5/48, tier 1): run, step_climb, arena, ferry.


func _init() -> void:
	id = &"vd_05"
	title = "Root Steps"
	hint = "A clean roll. Clear the ring. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 29.4
	silver_time = 47


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(8, 3)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.arena(14.0, 6, 1)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1011)
