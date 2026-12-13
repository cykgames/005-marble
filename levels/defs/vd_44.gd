extends LevelDef
## Generated (Verdant Deep 44/48, tier 2): bounce_gap, step_climb, belt_ride, key_gate, patrol_run.


func _init() -> void:
	id = &"vd_44"
	title = "Mossy Bounce"
	hint = "Bounce up, jump the gap. The belt carries you. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 19.1
	silver_time = 30.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.secret_behind()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1050)
