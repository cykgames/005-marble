extends LevelDef
## Generated (Verdant Deep 14/36, tier 2): crumble_cross, ferry, mud_pit, belt_ride, belt_crumble.


func _init() -> void:
	id = &"vd_14"
	title = "Vine Belt"
	hint = "The tiles will not hold. The tar slows you down. Green closes in behind you."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 37.8
	silver_time = 60.5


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
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1020)
