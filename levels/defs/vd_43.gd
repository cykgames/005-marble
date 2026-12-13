extends LevelDef
## Generated (Verdant Deep 43/48, tier 2): slalom, belt_crumble, zigzag, ferry, patrol_run.


func _init() -> void:
	id = &"vd_43"
	title = "Mossy Weave"
	hint = "Weave between the blocks. Zigzag onward. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 36.2
	silver_time = 57.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1049)
