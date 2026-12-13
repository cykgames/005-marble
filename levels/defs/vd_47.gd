extends LevelDef
## Generated (Verdant Deep 47/48, tier 2): key_gate, mud_pit, belt_crumble, bounce_up, crumble_cross.


func _init() -> void:
	id = &"vd_47"
	title = "Vine Lock"
	hint = "The key opens the gate. The belt feeds the crumble. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 28.6
	silver_time = 45.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.tip("The belt feeds the crumble")
	t.secret_guard(3.0, 3.6)
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.tip("The pad throws you up")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1053)
