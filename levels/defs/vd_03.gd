extends LevelDef
## Generated (Verdant Deep 3/48, tier 1): patrol_run, slalom, turn_loop, ferry.


func _init() -> void:
	id = &"vd_03"
	title = "Vine Watch"
	hint = "Dodge the patrol. Follow the turns. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26.6
	silver_time = 42.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.patrol(3.0, 3.2)
	t.run(4, 1)
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(3, 1)
	t.mover(8, 7)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.secret_below(1)
	t.finish()
	b.scenery(1009)
