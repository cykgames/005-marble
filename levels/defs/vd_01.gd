extends LevelDef
## Generated (Verdant Deep 1/36, tier 1): key_gate, bounce_gap, slalom, mud_pit.


func _init() -> void:
	id = &"vd_01"
	title = "Mossy Lock"
	hint = "The key opens the gate. Weave between the blocks. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 22.4
	silver_time = 35.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.run(3, 1)
	t.bounce(2.5)
	t.gap(3)
	t.run(5, 1)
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
