extends LevelDef
## Generated (Verdant Deep 13/48, tier 2): crumble_cross, key_gate, jet_run, mud_pit, turn_loop.


func _init() -> void:
	id = &"vd_13"
	title = "Mossy Crumble"
	hint = "The tiles will not hold. The current pushes you along. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26.6
	silver_time = 42.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(14, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1019)
