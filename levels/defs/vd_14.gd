extends LevelDef
## Generated (Verdant Deep 14/48, tier 2): crumble_cross, ferry, mud_pit, arena, bounce_gap.


func _init() -> void:
	id = &"vd_14"
	title = "Thorn Crumble"
	hint = "The tiles will not hold. The tar slows you down. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 37.9
	silver_time = 60.6


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mud(6)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.run(3, 1)
	t.bounce(3)
	t.gap(3.5)
	t.run(5, 1)
	t.tip("Bounce up, jump the gap")
	t.secret_guard(3.0, 3.6)
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1020)
