extends LevelDef
## Generated (Verdant Deep 32/36, tier 2): gap_hop, mud_pit, belt_crumble, zigzag, turn_loop.


func _init() -> void:
	id = &"vd_32"
	title = "Thorn Leap"
	hint = "Mind the gaps. The belt feeds the crumble. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 28.9
	silver_time = 46.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1038)
