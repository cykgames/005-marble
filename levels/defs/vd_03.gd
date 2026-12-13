extends LevelDef
## Generated (Verdant Deep 3/36, tier 1): patrol_run, slalom, turn_loop, drop_run.


func _init() -> void:
	id = &"vd_03"
	title = "Vine Watch"
	hint = "Dodge the patrol. Follow the turns. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 19.8
	silver_time = 31.7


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
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.drop(1.5)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.finish()
	b.scenery(1009)
