extends LevelDef
## Generated (Verdant Deep 40/48, tier 2): step_climb, crumble_cross, belt_ride, arena, patrol_run.


func _init() -> void:
	id = &"vd_40"
	title = "Fern Steps"
	hint = "Climb as you go. The belt carries you. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 29
	silver_time = 46.4


func build(b: LevelBuilder) -> void:
	var t := Trail.new(b)
	t.start()
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.step(1)
	t.run(4, 1)
	t.run(3, 1)
	t.crumbles(5)
	t.run(4, 1)
	t.checkpoint()
	t.run(3, 1)
	t.belt(10, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(3, 1)
	t.arena(14.0, 6, 2)
	t.run(4, 1)
	t.tip("Clear the ring")
	t.run(4, 1)
	t.patrol(3.0, 2.8)
	t.run(4, 1)
	t.tip("Dodge the patrol")
	t.trap(PowerUps.Kind.DIZZY)
	t.power(PowerUps.Kind.SHIELD)
	t.finish()
	b.scenery(1046)
