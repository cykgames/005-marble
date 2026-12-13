extends LevelDef
## Generated (Verdant Deep 38/48, tier 2): step_climb, belt_crumble, ferry, bounce_gap, run.


func _init() -> void:
	id = &"vd_38"
	title = "Thorn Steps"
	hint = "Climb as you go. The platform will not wait. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 30.9
	silver_time = 49.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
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
	t.run(10, 2)
	t.tip("A clean roll")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1044)
