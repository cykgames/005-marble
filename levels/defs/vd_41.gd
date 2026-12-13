extends LevelDef
## Generated (Verdant Deep 41/48, tier 2): zigzag, ferry, turn_loop, patrol_run, belt_crumble.


func _init() -> void:
	id = &"vd_41"
	title = "Canopy Zigzag"
	hint = "Zigzag onward. Follow the turns. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 32.6
	silver_time = 52.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.secret_guard(3.0, 3.6)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1047)
