extends LevelDef
## Generated (Verdant Deep 27/48, tier 2): mud_pit, turn_loop, zigzag, jet_run, belt_crumble.


func _init() -> void:
	id = &"vd_27"
	title = "Vine Tar"
	hint = "The tar slows you down. Zigzag onward. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 29
	silver_time = 46.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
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
	t.run(3, 1)
	t.jet(10, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1033)
