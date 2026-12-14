extends LevelDef
## Generated (Verdant Deep 45/48, tier 2): gap_hop, step_climb, key_gate, zigzag, slalom.


func _init() -> void:
	id = &"vd_45"
	title = "Fern Leap"
	hint = "Mind the gaps. The key opens the gate. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 25.1
	silver_time = 40.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.tip("Zigzag onward")
	t.run(3, 1)
	t.slalom(5)
	t.run(4, 1)
	t.tip("Weave between the blocks")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1051)
