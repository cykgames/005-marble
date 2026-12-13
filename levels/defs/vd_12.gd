extends LevelDef
## Generated (Verdant Deep 12/36, tier 1): belt_crumble, zigzag, mud_pit, turn_loop.


func _init() -> void:
	id = &"vd_12"
	title = "Canopy Belt"
	hint = "The belt feeds the crumble. The tar slows you down. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 25.4
	silver_time = 40.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(8, false, 5)
	t.crumbles(4)
	t.run(4, 1)
	t.secret_side(-1)
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.finish()
	b.scenery(1018)
