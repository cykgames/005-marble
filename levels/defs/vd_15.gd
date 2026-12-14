extends LevelDef
## Generated (Verdant Deep 15/48, tier 2): belt_crumble, zigzag, ferry, patrol_run, belt_ride.


func _init() -> void:
	id = &"vd_15"
	title = "Vine Belt"
	hint = "The belt feeds the crumble. The platform will not wait. Root and vine, do not stumble."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 33.6
	silver_time = 53.8


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.crumbles(4)
	t.run(4, 1)
	t.run(4, 1)
	t.gap(3)
	t.run(3, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.gap(3)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(1021)
