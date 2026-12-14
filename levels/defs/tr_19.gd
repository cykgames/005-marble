extends LevelDef
## Generated (Tidal Reef 19/48, tier 2): turn_loop, run, ferry, belt_ride, drop_run.


func _init() -> void:
	id = &"tr_19"
	title = "Tide Loop"
	hint = "Follow the turns. The platform will not wait. Low water, long jumps."
	biome = preload("res://resources/biomes/tidal.tres")
	gold_time = 28.2
	silver_time = 45.1
	gravity_scale = 0.75


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.turn(Trail.LEFT)
	t.run(4, 1)
	t.run(10, 3)
	t.checkpoint()
	t.run(3, 1)
	t.mover(10, 6)
	t.run(5, 1)
	t.tip("The platform will not wait")
	t.run(3, 1)
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.drop(2)
	t.run(4, 1)
	t.tip("Roll off the edges")
	t.trap(PowerUps.Kind.DIZZY)
	t.finish()
	b.scenery(3025)
