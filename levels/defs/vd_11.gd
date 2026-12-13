extends LevelDef
## Generated (Verdant Deep 11/36, tier 1): zigzag, belt_ride, bounce_gap, key_gate.


func _init() -> void:
	id = &"vd_11"
	title = "Root Zigzag"
	hint = "Zigzag onward. Bounce up, jump the gap. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 19
	silver_time = 30.4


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
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.secret_side(-1)
	t.finish()
	b.scenery(1017)
