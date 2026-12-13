extends LevelDef
## Generated (Verdant Deep 9/36, tier 1): gap_hop, bounce_gap, run, zigzag.


func _init() -> void:
	id = &"vd_09"
	title = "Vine Leap"
	hint = "Mind the gaps. A clean roll. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 18
	silver_time = 28.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.run(8, 3)
	t.tip("A clean roll")
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.finish()
	b.scenery(1015)
