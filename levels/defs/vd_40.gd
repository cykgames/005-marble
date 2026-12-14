extends LevelDef
## Generated (Verdant Deep 40/48, tier 2): step_climb, crumble_cross, belt_ride, key_gate, turn_loop.


func _init() -> void:
	id = &"vd_40"
	title = "Fern Steps"
	hint = "Climb as you go. The belt carries you. The undergrowth fights back."
	biome = preload("res://resources/biomes/jungle.tres")
	gold_time = 23.6
	silver_time = 37.8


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
	t.belt(12, false, 6)
	t.run(4, 1)
	t.tip("The belt carries you")
	t.run(4, 1)
	t.key()
	t.gate()
	t.run(4, 1)
	t.tip("The key opens the gate")
	t.secret_side(1)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.turn(Trail.RIGHT)
	t.run(4, 1)
	t.tip("Follow the turns")
	t.trap(PowerUps.Kind.SLOW)
	t.finish()
	b.scenery(1046)
