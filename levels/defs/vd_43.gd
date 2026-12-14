extends LevelDef
## Generated (Verdant Deep 43/48, tier 2): slalom, belt_crumble, zigzag, gap_hop, belt_ride.


func _init() -> void:
	id = &"vd_43"
	title = "Mossy Belt"
	hint = "Weave between the blocks. Zigzag onward. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 30.9
	silver_time = 49.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.secret_side(1)
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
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
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1049)
