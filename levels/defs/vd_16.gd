extends LevelDef
## Generated (Verdant Deep 16/48, tier 2): turn_loop, arena, drop_run, zigzag, belt_crumble.


func _init() -> void:
	id = &"vd_16"
	title = "Fern Loop"
	hint = "Follow the turns. Roll off the edges. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 31.6
	silver_time = 50.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.secret_guard(3.0, 3.6)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1022)
