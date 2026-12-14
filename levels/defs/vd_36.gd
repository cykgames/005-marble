extends LevelDef
## Generated (Verdant Deep 36/48, tier 2): step_climb, run, ferry, bounce_gap, key_gate.


func _init() -> void:
	id = &"vd_36"
	title = "Canopy Steps"
	hint = "Climb as you go. The platform will not wait. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 26.1
	silver_time = 41.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(12, 2)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1042)
