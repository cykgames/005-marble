extends LevelDef
## Generated (Verdant Deep 7/36, tier 1): run, gap_hop, bounce_gap, belt_crumble.


func _init() -> void:
	id = &"vd_07"
	title = "Mossy Leap"
	hint = "A clean roll. Bounce up, jump the gap. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 20.8
	silver_time = 33.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(8, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.belt(10, false, 5)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.finish()
	b.scenery(1013)
