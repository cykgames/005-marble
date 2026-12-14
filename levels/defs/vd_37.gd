extends LevelDef
## Generated (Verdant Deep 37/48, tier 2): step_climb, gap_hop, belt_crumble, crumble_cross, jet_run.


func _init() -> void:
	id = &"vd_37"
	title = "Mossy Steps"
	hint = "Climb as you go. The belt feeds the crumble. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 28.9
	silver_time = 46.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3.5)
	t.run(5, 1)
	t.secret_side(-1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.jet(12, 10)
	t.run(4, 1)
	t.tip("The current pushes you along")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1043)
