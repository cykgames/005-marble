extends LevelDef
## Generated (Verdant Deep 13/36, tier 2): crumble_cross, key_gate, bounce_gap, mud_pit, step_climb.


func _init() -> void:
	id = &"vd_13"
	title = "Mossy Crumble"
	hint = "The tiles will not hold. Bounce up, jump the gap. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 24.5
	silver_time = 39.2


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.run(3, 1)
	t.mud(8)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1019)
