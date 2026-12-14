extends LevelDef
## Generated (Glassworks 10/48, tier 0): ferry, turntable, step_climb.


func _init() -> void:
	id = &"gw_10"
	title = "Crystal Ferry"
	hint = "The platform will not wait. The floor turns under you. Glass underfoot, nothing wasted."
	biome = preload("res://resources/biomes/glasshouse.tres")
	gold_time = 22
	silver_time = 35.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.mover(6, 8)
	t.run(5, 1)
	t.run(3, 1)
	t.turntable(2.4, 0.7)
	t.run(4, 1)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.step(0.8)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.power(PowerUps.Kind.GRIP)
	t.finish()
	b.scenery(16)
