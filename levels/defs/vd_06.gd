extends LevelDef
## Generated (Verdant Deep 6/48, tier 1): bounce_gap, zigzag, belt_crumble, turn_loop.


func _init() -> void:
	id = &"vd_06"
	title = "Canopy Bounce"
	hint = "Bounce up, jump the gap. The belt feeds the crumble. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 23.2
	silver_time = 37.1


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 5)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.finish()
	b.scenery(1012)
