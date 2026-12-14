extends LevelDef
## Generated (Verdant Deep 38/48, tier 2): jet_run, step_climb, belt_crumble, ferry, bounce_gap.


func _init() -> void:
	id = &"vd_38"
	title = "Thorn Current"
	hint = "The current pushes you along. The belt feeds the crumble. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 33.1
	silver_time = 53


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.jet(14, 10)
	t.run(4, 1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.secret_below(1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1044)
