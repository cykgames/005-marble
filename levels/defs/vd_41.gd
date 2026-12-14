extends LevelDef
## Generated (Verdant Deep 41/48, tier 2): zigzag, ferry, turn_loop, gap_hop, bounce_gap.


func _init() -> void:
	id = &"vd_41"
	title = "Canopy Zigzag"
	hint = "Zigzag onward. Follow the turns. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 28.8
	silver_time = 46.1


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
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Mind the gaps")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1047)
