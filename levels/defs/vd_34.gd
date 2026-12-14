extends LevelDef
## Generated (Verdant Deep 34/48, tier 2): key_gate, run, slalom, arena, ferry.


func _init() -> void:
	id = &"vd_34"
	title = "Fern Lock"
	hint = "The key opens the gate. Weave between the blocks. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 36.2
	silver_time = 57.9


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.run(12, 3)
	t.checkpoint()
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1040)
