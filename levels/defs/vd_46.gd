extends LevelDef
## Generated (Verdant Deep 46/48, tier 2): key_gate, gap_hop, drop_run, jet_run, run.


func _init() -> void:
	id = &"vd_46"
	title = "Root Lock"
	hint = "The key opens the gate. Roll off the edges. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 21.1
	silver_time = 33.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.checkpoint()
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.run(3, 1)
	t.jet(14, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(12, 3)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1052)
