extends LevelDef
## Generated (Verdant Deep 24/48, tier 2): key_gate, turn_loop, jet_run, mud_pit, ferry.


func _init() -> void:
	id = &"vd_24"
	title = "Thorn Lock"
	hint = "The key opens the gate. The current pushes you along. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 30.8
	silver_time = 49.3


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.jet(14, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1030)
