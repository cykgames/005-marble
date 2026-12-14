extends LevelDef
## Generated (Verdant Deep 7/48, tier 1): run, gap_hop, jet_run, key_gate.


func _init() -> void:
	id = &"vd_07"
	title = "Mossy Leap"
	hint = "A clean roll. The current pushes you along. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 17.4
	silver_time = 27.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(8, 3)
	t.run(4, 1)
	t.gap(3)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(12, 8.5)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.finish()
	b.scenery(1013)
