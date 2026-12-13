extends LevelDef
## Generated (Verdant Deep 19/36, tier 2): turn_loop, slalom, zigzag, patrol_run, arena.


func _init() -> void:
	id = &"vd_19"
	title = "Mossy Loop"
	hint = "Follow the turns. Zigzag onward. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 30.8
	silver_time = 49.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.trap(PowerUps.Kind.SLOW)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1025)
