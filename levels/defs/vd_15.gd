extends LevelDef
## Generated (Verdant Deep 15/36, tier 2): belt_crumble, zigzag, ferry, bounce_gap, bounce_up.


func _init() -> void:
	id = &"vd_15"
	title = "Vine Bounce"
	hint = "The belt feeds the crumble. The platform will not wait. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 31.7
	silver_time = 50.7


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(8, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.gap(3)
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
	t.run(3, 1)
	t.bounce(3)
	t.run(4, 1)
	t.trap(PowerUps.Kind.HEAVY)
	t.finish()
	b.scenery(1021)
