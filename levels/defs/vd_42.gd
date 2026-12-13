extends LevelDef
## Generated (Verdant Deep 42/48, tier 2): arena, zigzag, mud_pit, step_climb, crumble_cross.


func _init() -> void:
	id = &"vd_42"
	title = "Canopy Ring"
	hint = "Clear the ring. The tar slows you down. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 33.6
	silver_time = 53.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.secret_side(-1)
	t.checkpoint()
	t.run(3, 1)
	t.mud(10)
	t.run(4, 1)
	t.tip("The tar slows you down")
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.tip("Climb as you go")
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.tip("The tiles will not hold")
	t.trap(PowerUps.Kind.HEAVY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1048)
