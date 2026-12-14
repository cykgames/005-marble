extends LevelDef
## Generated (Verdant Deep 1/48, tier 1): key_gate, jet_run, slalom, mud_pit.


func _init() -> void:
	id = &"vd_01"
	title = "Mossy Lock"
	hint = "The key opens the gate. Weave between the blocks. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 24.6
	silver_time = 39.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.run(3, 1)
	t.jet(14, 8.5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(4)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.finish()
	b.scenery(1007)
