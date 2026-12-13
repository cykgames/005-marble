extends LevelDef
## Generated (Verdant Deep 37/48, tier 2): step_climb, gap_hop, crumble_cross, bounce_gap, drop_run.


func _init() -> void:
	id = &"vd_37"
	title = "Mossy Steps"
	hint = "Climb as you go. The tiles will not hold. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 22.8
	silver_time = 36.5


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
	t.checkpoint()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1043)
