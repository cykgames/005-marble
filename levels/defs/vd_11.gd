extends LevelDef
## Generated (Verdant Deep 11/48, tier 1): zigzag, belt_ride, jet_run, slalom.


func _init() -> void:
	id = &"vd_11"
	title = "Root Zigzag"
	hint = "Zigzag onward. The current pushes you along. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 24.2
	silver_time = 38.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(2.5)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(2.5)
	t.run(4, 1)
	t.run(3, 1)
	t.belt(10, false, 5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(10, 8.5)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.secret_guard(3.0, 3.6)
	t.finish()
	b.scenery(1017)
